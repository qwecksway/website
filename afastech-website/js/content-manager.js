(function () {
  "use strict";

  function createClient() {
    if (!window.supabase || !window.AFASTECH_SUPABASE_URL || !window.AFASTECH_SUPABASE_ANON_KEY) return null;
    return window.supabase.createClient(window.AFASTECH_SUPABASE_URL, window.AFASTECH_SUPABASE_ANON_KEY, {
      auth: { autoRefreshToken: true, persistSession: true, detectSessionInUrl: true }
    });
  }

  function byId(id) { return document.getElementById(id); }
  function textElement(tag, className, text) {
    var element = document.createElement(tag);
    if (className) element.className = className;
    element.textContent = text;
    return element;
  }
  function setStatus(element, message, kind) {
    if (!element) return;
    element.textContent = message;
    element.className = "alert " + (kind ? "alert-" + kind + " show" : "");
  }
  function formatDate(value) {
    if (!value) return "Date to be announced";
    return new Intl.DateTimeFormat("en-GB", { day: "numeric", month: "long", year: "numeric" }).format(new Date(value + "T00:00:00"));
  }
  function setOptions(select, items, valueKey, labelBuilder) {
    select.replaceChildren();
    var placeholder = document.createElement("option");
    placeholder.value = "";
    placeholder.textContent = "Choose an option";
    select.append(placeholder);
    items.forEach(function (item) {
      var option = document.createElement("option");
      option.value = item[valueKey];
      option.textContent = labelBuilder(item);
      select.append(option);
    });
  }

  async function renderPublic(client) {
    var newsHost = document.querySelector("[data-managed-news]");
    var eventsHost = document.querySelector("[data-managed-events]");
    if (!newsHost && !eventsHost) return;
    var result = await client.from("website_posts")
      .select("id, content_type, title, summary, event_date, event_time, location, link_url, published_at")
      .eq("is_published", true).order("published_at", { ascending: false }).limit(30);
    if (result.error || !result.data || !result.data.length) return;

    if (newsHost) {
      var news = result.data.filter(function (item) { return item.content_type === "news"; });
      if (news.length) {
        newsHost.replaceChildren();
        news.forEach(function (item) {
          var card = textElement("article", "card news-card", "");
          card.append(textElement("span", "tag tag-gold", "School news"));
          card.append(textElement("h4", "", item.title));
          card.append(textElement("p", "news-meta", formatDate(item.published_at ? item.published_at.slice(0, 10) : null)));
          card.append(textElement("p", "", item.summary));
          if (item.link_url) {
            var link = textElement("a", "", "Read more");
            link.href = item.link_url;
            card.append(link);
          }
          newsHost.append(card);
        });
        newsHost.hidden = false;
        var fallbackNews = document.querySelector("[data-static-news]");
        if (fallbackNews) fallbackNews.hidden = true;
      }
    }

    if (eventsHost) {
      var events = result.data.filter(function (item) { return item.content_type === "event"; });
      events.sort(function (a, b) { return String(a.event_date || "9999").localeCompare(String(b.event_date || "9999")); });
      if (events.length) {
        var homeEventsSection = eventsHost.closest("[data-home-managed-events]");
        if (homeEventsSection) homeEventsSection.hidden = false;
        eventsHost.replaceChildren();
        events.forEach(function (item) {
          var row = textElement("li", "step-item", "");
          var date = item.event_date ? new Date(item.event_date + "T00:00:00") : null;
          row.append(textElement("span", "step-num managed-event-day", date ? String(date.getDate()).padStart(2, "0") : "--"));
          var body = textElement("div", "step-body", "");
          body.append(textElement("span", "tag tag-gold", "School event"));
          body.append(textElement("h4", "", item.title));
          body.append(textElement("p", "news-meta", [formatDate(item.event_date), item.event_time, item.location].filter(Boolean).join(" · ")));
          body.append(textElement("p", "", item.summary));
          row.append(body);
          eventsHost.append(row);
        });
        eventsHost.hidden = false;
        var fallbackEvents = document.querySelector("[data-static-events]");
        if (fallbackEvents) fallbackEvents.hidden = true;
      }
    }
  }

  function audienceLabel(value) {
    return value === "student" ? "Students only" : value === "staff" ? "Teachers / staff only" : "Students and teachers";
  }

  function renderContentList(items, client) {
    var host = byId("admin-content-list");
    host.replaceChildren();
    if (!items.length) {
      host.append(textElement("p", "admin-list-empty", "No managed posts or announcements yet."));
      return;
    }
    items.forEach(function (item) {
      var article = textElement("article", "admin-content-item", "");
      var heading = textElement("div", "admin-content-item-head", "");
      var main = document.createElement("div");
      main.append(textElement("span", "tag", item.kind === "announcement" ? audienceLabel(item.audience) : item.content_type));
      main.append(textElement("h3", "", item.title));
      var remove = textElement("button", "btn btn-outline btn-small", "Delete");
      remove.type = "button";
      remove.addEventListener("click", async function () {
        if (!window.confirm("Delete this item? It will disappear immediately.")) return;
        remove.disabled = true;
        var result = item.kind === "announcement"
          ? await client.from("portal_announcements").delete().eq("id", item.id)
          : await client.from("website_posts").delete().eq("id", item.id);
        if (result.error) {
          remove.disabled = false;
          setStatus(byId("admin-content-status"), "Delete failed: " + result.error.message, "error");
          return;
        }
        article.remove();
        setStatus(byId("admin-content-status"), "Item deleted.", "success");
      });
      heading.append(main, remove);
      article.append(heading);
      article.append(textElement("p", "", item.summary || item.body || ""));
      host.append(article);
    });
  }

  async function loadAdminContent(client) {
    var results = await Promise.all([
      client.from("website_posts").select("id, content_type, title, summary, event_date, published_at").order("created_at", { ascending: false }),
      client.from("portal_announcements").select("id, audience, title, body, published_at").order("published_at", { ascending: false })
    ]);
    if (results[0].error) throw results[0].error;
    if (results[1].error) throw results[1].error;
    var items = (results[0].data || []).map(function (item) { return Object.assign({ kind: "post" }, item); });
    items = items.concat((results[1].data || []).map(function (item) { return Object.assign({ kind: "announcement" }, item); }));
    renderContentList(items, client);
  }

  async function loadAdminTimetables(client, academicData) {
    var result = await client.from("class_timetable_documents")
      .select("id, title, file_name, file_path, class_id, academic_year_id, published_at").order("published_at", { ascending: false });
    if (result.error) throw result.error;
    var classes = {};
    var years = {};
    (academicData.classes || []).forEach(function (item) { classes[item.id] = item.name; });
    (academicData.years || []).forEach(function (item) { years[item.id] = item.name; });
    var host = byId("admin-timetable-list");
    host.replaceChildren();
    if (!result.data.length) {
      host.append(textElement("p", "admin-list-empty", "No class timetables have been uploaded."));
      return;
    }
    result.data.forEach(function (item) {
      var row = textElement("article", "admin-content-item", "");
      var heading = textElement("div", "admin-content-item-head", "");
      var details = document.createElement("div");
      details.append(textElement("h3", "", item.title));
      details.append(textElement("p", "", [classes[item.class_id] || "Class", years[item.academic_year_id] || "Academic year", item.file_name].join(" · ")));
      var actions = textElement("div", "admin-content-actions", "");
      var open = textElement("button", "btn btn-outline btn-small", "Open PDF");
      open.type = "button";
      open.addEventListener("click", async function () {
        var signed = await client.storage.from("school-timetables").createSignedUrl(item.file_path, 120);
        if (signed.error) {
          setStatus(byId("admin-timetable-status"), "Open failed: " + signed.error.message, "error");
          return;
        }
        window.open(signed.data.signedUrl, "_blank", "noopener");
      });
      var remove = textElement("button", "btn btn-outline btn-small", "Delete");
      remove.type = "button";
      remove.addEventListener("click", async function () {
        if (!window.confirm("Delete this timetable from the assigned class?")) return;
        var removed = await client.from("class_timetable_documents").delete().eq("id", item.id);
        if (removed.error) {
          setStatus(byId("admin-timetable-status"), "Delete failed: " + removed.error.message, "error");
          return;
        }
        await client.storage.from("school-timetables").remove([item.file_path]);
        row.remove();
      });
      actions.append(open, remove);
      heading.append(details, actions);
      row.append(heading);
      host.append(row);
    });
  }

  async function initAdmin(client) {
    var contentForm = byId("admin-content-form");
    var timetableForm = byId("admin-timetable-form");
    if (!contentForm || !timetableForm) return;
    var academicResult = await client.rpc("admin_list_academic_data");
    if (academicResult.error) throw academicResult.error;
    var academicData = academicResult.data || {};
    setOptions(byId("admin-content-audience"), [
      { value: "student", label: "Students only" }, { value: "staff", label: "Teachers / staff only" }, { value: "all", label: "Students and teachers" }
    ], "value", function (item) { return item.label; });
    setOptions(byId("admin-timetable-class"), academicData.classes || [], "id", function (item) {
      return item.name + (item.programme ? " · " + item.programme : "");
    });
    setOptions(byId("admin-timetable-year"), academicData.years || [], "id", function (item) {
      return item.name + (item.is_current ? " (current)" : "");
    });
    var currentYear = (academicData.years || []).find(function (item) { return item.is_current; });
    if (currentYear) byId("admin-timetable-year").value = currentYear.id;

    function updateContentFields() {
      var kind = byId("admin-content-kind").value;
      var isAnnouncement = kind === "announcement";
      var isEvent = kind === "event";
      byId("admin-event-fields").hidden = !isEvent;
      byId("admin-announcement-audience").hidden = !isAnnouncement;
      byId("admin-content-audience").required = isAnnouncement;
      byId("admin-content-date").required = isEvent;
      byId("admin-content-link-field").hidden = isAnnouncement;
    }
    byId("admin-content-kind").addEventListener("change", updateContentFields);
    updateContentFields();

    contentForm.addEventListener("submit", async function (event) {
      event.preventDefault();
      var button = contentForm.querySelector("button[type='submit']");
      button.disabled = true;
      var kind = byId("admin-content-kind").value;
      var title = byId("admin-content-title").value.trim();
      var body = byId("admin-content-body").value.trim();
      var result;
      if (kind === "announcement") {
        result = await client.from("portal_announcements").insert({
          audience: byId("admin-content-audience").value, title: title, body: body, published_at: new Date().toISOString()
        });
      } else {
        result = await client.from("website_posts").insert({
          content_type: kind, title: title, summary: body.length > 500 ? body.slice(0, 497) + "..." : body, body: body,
          event_date: kind === "event" ? byId("admin-content-date").value || null : null,
          event_time: kind === "event" ? byId("admin-content-time").value.trim() || null : null,
          location: kind === "event" ? byId("admin-content-location").value.trim() || null : null,
          link_url: byId("admin-content-link").value.trim() || null, is_published: true, published_at: new Date().toISOString()
        });
      }
      button.disabled = false;
      if (result.error) {
        setStatus(byId("admin-content-status"), "Publish failed: " + result.error.message, "error");
        return;
      }
      contentForm.reset();
      updateContentFields();
      var destination = kind === "announcement" ? "the selected dashboard(s)" : (kind === "event" ? "the Events page" : "the News & Media page");
      var status = byId("admin-content-status");
      setStatus(status, "Published successfully to " + destination + ".", "success");
      if (kind !== "announcement") {
        var view = document.createElement("a");
        view.href = kind === "event" ? "events.html" : "news.html";
        view.textContent = " View " + (kind === "event" ? "Events" : "News") + " page";
        view.target = "_blank";
        view.rel = "noopener";
        status.appendChild(view);
      }
      await loadAdminContent(client);
    });

    timetableForm.addEventListener("submit", async function (event) {
      event.preventDefault();
      var file = byId("admin-timetable-file").files[0];
      var status = byId("admin-timetable-status");
      if (!file || file.type !== "application/pdf" || file.size > 15 * 1024 * 1024) {
        setStatus(status, "Choose a PDF timetable no larger than 15 MB.", "error");
        return;
      }
      var button = timetableForm.querySelector("button[type='submit']");
      button.disabled = true;
      var yearId = byId("admin-timetable-year").value;
      var classId = byId("admin-timetable-class").value;
      var path = yearId + "/" + classId + "/" + Date.now() + "-" + file.name.replace(/[^A-Za-z0-9._-]/g, "-");
      var upload = await client.storage.from("school-timetables").upload(path, file, { contentType: "application/pdf" });
      if (upload.error) {
        button.disabled = false;
        setStatus(status, "Upload failed: " + upload.error.message, "error");
        return;
      }
      var save = await client.from("class_timetable_documents").upsert({
        class_id: classId, academic_year_id: yearId, title: byId("admin-timetable-title").value.trim(),
        file_name: file.name, file_path: path, published_at: new Date().toISOString()
      }, { onConflict: "class_id,academic_year_id" });
      if (save.error) {
        await client.storage.from("school-timetables").remove([path]);
        button.disabled = false;
        setStatus(status, "Save failed: " + save.error.message, "error");
        return;
      }
      button.disabled = false;
      timetableForm.reset();
      if (currentYear) byId("admin-timetable-year").value = currentYear.id;
      setStatus(status, "Timetable published to the selected class.", "success");
      await loadAdminTimetables(client, academicData);
    });
    await Promise.all([loadAdminContent(client), loadAdminTimetables(client, academicData)]);
  }

  window.AfastechContent = { initAdmin: initAdmin, renderPublic: renderPublic };
  var client = createClient();
  if (client) renderPublic(client).catch(function (error) { console.warn("Managed website content could not be loaded.", error); });
})();

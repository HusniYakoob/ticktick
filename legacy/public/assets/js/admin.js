/* ============================================================
   Tick Tick — Admin JS
   ============================================================ */
$(function () {

  /* ── Sidebar toggle (mobile) ── */
  var $sidebar   = $('#ttSidebar');
  var $backdrop  = $('#sidebarBackdrop');
  var $toggleBtn = $('#sidebarToggle');
  var $closeBtn  = $('#sidebarClose');

  function openSidebar()  { $sidebar.addClass('open'); $backdrop.addClass('open'); }
  function closeSidebar() { $sidebar.removeClass('open'); $backdrop.removeClass('open'); }

  if ($toggleBtn.length) $toggleBtn.on('click', openSidebar);
  if ($closeBtn.length)  $closeBtn.on('click', closeSidebar);
  if ($backdrop.length)  $backdrop.on('click', closeSidebar);

  /* ── Auto-dismiss flash messages ── */
  setTimeout(function () {
    $('.tt-flash').fadeOut(500, function () { $(this).remove(); });
  }, 5000);

  /* ── Image preview on single file input ── */
  window.previewImage = function (input, previewId) {
    var $preview = $('#' + previewId);
    if (!input.files || !input.files[0]) return;
    var reader = new FileReader();
    reader.onload = function (e) {
      $preview.html('<img src="' + e.target.result + '" style="max-height:80px;border-radius:6px;border:1px solid #e0ebeb"><p class="tt-preview-label">New image selected</p>').show();
    };
    reader.readAsDataURL(input.files[0]);
  };

  /* ── Multiple image preview ── */
  window.previewMultiple = function (input) {
    var $grid = $('#newImagesPreview');
    $grid.empty();
    if (!input.files || !input.files.length) return;
    $.each(input.files, function (i, file) {
      var reader = new FileReader();
      reader.onload = function (e) {
        $grid.append(
          $('<div>').addClass('tt-img-item').append(
            $('<img>').attr('src', e.target.result)
          )
        );
      };
      reader.readAsDataURL(file);
    });
  };

  /* ── File drop hover effect ── */
  $('.tt-file-drop').on('dragover', function (e) {
    e.preventDefault();
    $(this).css('border-color', 'var(--teal)').css('background', 'rgba(13,74,74,0.03)');
  }).on('dragleave drop', function (e) {
    e.preventDefault();
    $(this).css('border-color', '').css('background', '');
  });

});

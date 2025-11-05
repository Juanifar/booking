<div class="modal fade" tabindex="-1" role="dialog" id="confirm-modal" aria-hidden="true">
  <div class="modal-dialog modal-md" role="document">
    <form id="confirm-form" action="" method="POST" class="modal-content">
      @csrf
      <input type="hidden" id="lara-method" name="_method" value="">

      <div class="modal-header">
        <h5 class="modal-title"></h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">×</span>
        </button>
      </div>

      <div class="modal-body">
        <!-- Diisi via JS -->
      </div>

      <div class="modal-footer">
        <button type="submit" id="submit-btn" class="">Ya</button>
        <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
      </div>
    </form>
  </div>
</div>

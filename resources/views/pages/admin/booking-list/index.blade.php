@extends('layouts.main')

@section('title', 'Booking List - ROOMING')

@section('header-title', 'Booking List')
    
@section('breadcrumbs')
  <div class="breadcrumb-item"><a href="#">Transaksi</a></div>
  <div class="breadcrumb-item active">Booking List</div>
@endsection

@section('section-title', 'Booking List')
    
@section('section-lead')
  Berikut ini adalah daftar seluruh booking dari setiap user.
@endsection

@section('content')
<div class="row mb-3">
  <div class="col-md-3">
    <input type="date" id="filter-date" class="form-control" placeholder="Filter Tanggal">
  </div>
  <div class="col-md-3">
    <select id="filter-status" class="form-control">
      <option value="">Semua Status</option>
      <option value="PENDING">PENDING</option>
      <option value="DISETUJUI">DISETUJUI</option>
      <option value="DITOLAK">DITOLAK</option>
      <option value="DIGUNAKAN">DIGUNAKAN</option>
      <option value="SELESAI">SELESAI</option>
      <option value="EXPIRED">EXPIRED</option>
      <option value="BATAL">BATAL</option>
    </select>
  </div>
</div>

  @component('components.datatables')
    
    @slot('table_id', 'booking-list-table')

    @slot('table_header')
      <tr>
        <th>#</th>
        <th>Foto</th>
        <th>Ruangan</th>
        <th>User</th>
        <th>Tanggal</th>
        <th>Waktu Mulai</th>
        <th>Waktu Selesai</th>
        <th>Keperluan</th> 
        <th>Status</th> 
      </tr>
    @endslot
      
  @endcomponent

@endsection

@push('after-script')
<script src="//cdn.datatables.net/plug-ins/1.10.22/dataRender/ellipsis.js"></script>

<script>
  $(document).ready(function () {
    // Inisialisasi datatable
    var table = $('#booking-list-table').DataTable({
      processing: true,
      serverSide: true,
      ajax: {
        url: '{{ route('booking-list.json') }}',
        data: function(d) {
          d.date = $('#filter-date').val();
          d.status = $('#filter-status').val();
        }
      },
      columnDefs: [
        {
          targets: [4],
          orderData: [4, 5]
        },
        {
          targets: [5],
          orderData: [5, 4]
        },
        {
          targets: 7,
          render: $.fn.dataTable.render.ellipsis(20, true)
        },
      ],
      order: [[4, 'desc'], [5, 'desc']],
      columns: [
        {
          name: 'DT_RowIndex',
          data: 'DT_RowIndex',
          orderable: false,
          searchable: false,
        },
        {
          name: 'room.photo',
          data: 'room.photo',
          orderable: false,
          searchable: false,
          render: function (data, type, row) {
            if (data != null) {
              return `<div class="gallery gallery-fw">
                        <a href="{{ asset('storage/${data}') }}" data-toggle="lightbox">
                          <img src="{{ asset('storage/${data}') }}" class="img-fluid" style="min-width: 80px; height: auto;">
                        </a>
                      </div>`;
            } else {
              return '-';
            }
          }
        },
        {
          name: 'room.name',
          data: 'room.name',
          orderable: false,
          render: function (data, type, row) {
            var result = data;
            var now = new Date();
            var data_date = new Date(`${row.date}T${row.start_time}`);
            var is_touch_device = 'ontouchstart' in window || navigator.msMaxTouchPoints;

            result += is_touch_device ? '<div>' : '<div class="table-links">';

            if (data_date > now && (row.status === 'PENDING' || row.status === 'DITOLAK')) {
              result += `<a href="javascript:;" data-id="${row.id}" data-title="Setujui" data-body="Yakin setujui booking ini?" data-value="1" class="text-primary" id="acc-btn">Setujui</a>`;
              result += '<div class="bullet"></div>';
            }

            if (row.status === 'PENDING' || row.status === 'DISETUJUI') {
              result += `<a href="javascript:;" data-id="${row.id}" data-title="Tolak" data-body="Yakin tolak booking ini?" data-value="0" class="text-danger" id="deny-btn">Tolak</a>`;
            }

            result += '</div>';
            return result;
          }
        },
        {
          name: 'user.name',
          data: 'user.name',
          orderable: false,
        },
        {
          name: 'date',
          data: 'date',
        },
        {
          name: 'start_time',
          data: 'start_time',
        },
        {
          name: 'end_time',
          data: 'end_time',
        },
        {
          name: 'purpose',
          data: 'purpose',
        },
        {
          name: 'status',
          data: 'status',
          render: function (data) {
            var badgeClass = {
              PENDING: 'info',
              DISETUJUI: 'primary',
              DIGUNAKAN: 'primary',
              DITOLAK: 'danger',
              EXPIRED: 'warning',
              BATAL: 'warning',
              SELESAI: 'success'
            }[data] || 'secondary';

            return `<span class="badge badge-${badgeClass}">${data}</span>`;
          }
        },
      ],
    });

    // Trigger reload saat filter berubah
    $('#filter-date, #filter-status').on('change', function () {
      table.ajax.reload();
    });

    // Modal konfirmasi
    $(document).on('click', '#acc-btn, #deny-btn', function () {
      var id = $(this).data('id');
      var title = $(this).data('title');
      var body = $(this).data('body');
      var value = $(this).data('value');
      var submit_btn_class = (value === 1) ? 'btn btn-primary' : 'btn btn-danger';

      $('.modal-title').html(title);
      $('.modal-body').html(body);
      $('#confirm-form').attr('action', '{{ url('admin/booking-list') }}/' + id + '/update/' + value);
      $('#confirm-form').attr('method', 'POST');
      $('#submit-btn').attr('class', submit_btn_class);
      $('#lara-method').attr('value', 'put');
      $('#confirm-modal').modal('show');
    });

    // Lightbox
    $(document).on('click', '[data-toggle="lightbox"]', function (event) {
      event.preventDefault();
      $(this).ekkoLightbox();
    });
  });
</script>

@include('includes.lightbox')
@include('includes.notification')
@include('includes.confirm-modal')
@endpush

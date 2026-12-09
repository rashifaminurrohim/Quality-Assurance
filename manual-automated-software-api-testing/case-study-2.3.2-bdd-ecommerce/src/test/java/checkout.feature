Feature: Diskon otomatis saat checkout
  Sebagai pengguna, saya ingin mendapatkan diskon otomatis sebesar 10% saat belanja minimum Rp500.000 dan menggunakan metode pembayaran ShopeePay.

  Scenario: Pengguna memenuhi syarat untuk mendapatkan diskon
    Given pengguna memiliki barang di keranjang belanja dengan total Rp600.000
    And pengguna memilih metode pembayaran ShopeePay
    When pengguna melakukan checkout
    Then total pembayaran yang ditampilkan adalah Rp540.000
    And diskon sebesar Rp60.000 diterapkan secara otomatis

  Scenario: Pengguna tidak memenuhi syarat karena total belanja kurang dari Rp500.000
    Given pengguna memiliki barang di keranjang belanja dengan total Rp400.000
    And pengguna memilih metode pembayaran ShopeePay
    When pengguna melakukan checkout
    Then total pembayaran yang ditampilkan adalah Rp400.000
    And tidak ada diskon yang diterapkan

  Scenario: Pengguna tidak memenuhi syarat karena tidak menggunakan metode pembayaran ShopeePay
    Given pengguna memiliki barang di keranjang belanja dengan total Rp600.000
    And pengguna memilih metode pembayaran selain ShopeePay
    When pengguna melakukan checkout
    Then total pembayaran yang ditampilkan adalah Rp600.000
    And tidak ada diskon yang diterapkan
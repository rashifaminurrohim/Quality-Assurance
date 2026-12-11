public class CheckoutValidation {
    public static void main(String[] args) {
        int jumlahItem = 3;
        double totalBelanja = 550000;
        String metodePembayaran = "ShopeePay";

        boolean memenuhiSyarat = jumlahItem >= 3 &&
                totalBelanja >= 500000 &&
                metodePembayaran.equals("ShopeePay");

        double diskon = 0;
        if (memenuhiSyarat) {
            diskon = totalBelanja * 0.10;
        }

        double totalAkhir = totalBelanja - diskon;

        System.out.println("Jumlah Item: " + jumlahItem);
        System.out.println("Total Belanja: Rp" + totalBelanja);
        System.out.println("Metode Pembayaran: " + metodePembayaran);
        System.out.println("Diskon: Rp" + diskon);
        System.out.println("Total Setelah Diskon: Rp" + totalAkhir);
    }
}
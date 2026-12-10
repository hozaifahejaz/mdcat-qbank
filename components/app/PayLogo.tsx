/* Payment brand marks on a white tile, so each brand shows in its own colours in light and dark mode.
   Brands with a file in public/pay show that file. The rest show their name in brand colours until their
   official artwork is added to public/pay and given a src here. */
export type Brand = "jazzcash" | "easypaisa" | "visa" | "mastercard" | "unionpay" | "raast";

const brands: Record<Brand, { name: string; src?: string; w?: number; h?: number }> = {
  jazzcash: { name: "JazzCash" },
  easypaisa: { name: "Easypaisa" },
  // Width and height (the files' own proportions) are set so the row doesn't jump while they load.
  visa: { name: "Visa", src: "/pay/visa.svg", w: 240, h: 78 },
  mastercard: { name: "Mastercard", src: "/pay/mastercard.svg", w: 152, h: 94 },
  unionpay: { name: "UnionPay", src: "/pay/unionpay.svg", w: 256, h: 160 },
  raast: { name: "Raast" },
};

export const brandName = (b: Brand) => brands[b].name;

export default function PayLogo({ brand, size = "md" }: { brand: Brand; size?: "sm" | "md" }) {
  const b = brands[brand];
  return (
    <span className={`plogo ${size} b-${brand}`}>
      {b.src ? <img src={b.src} alt={b.name} width={b.w} height={b.h} /> : <span className="wordmark">{b.name}</span>}
    </span>
  );
}

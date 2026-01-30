module rajasolo::rajasolo;

use sui::coin::{Self, TreasuryCap};

/// Nama struct harus huruf besar semua untuk One-Time Witness (OTW)
public struct RAJASOLO has drop {}

/// Fungsi init otomatis dipanggil SEKALI saja saat publish
fun init(witness: RAJASOLO, ctx: &mut TxContext) {
    let (treasury_cap, metadata) = coin::create_currency(
        witness, 
        6,                                    // Decimals
        b"RAJA",                              // Symbol
        b"RAJA SOLO",                         // Name
        b"SAYA AKAN PULANG KE SOLO",          // Description
        option::some(sui::url::new_unsafe_from_bytes(b"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQh1cpBR8d2D2P55Z2kQzlr6uGuhRfWzEnoVQ&s")), // Icon URL
        ctx
    );

    // Kirim Metadata ke sender (agar bisa diedit nanti)
    transfer::public_transfer(metadata, ctx.sender());
    // Kirim TreasuryCap ke sender (agar bisa minting)
    transfer::public_transfer(treasury_cap, ctx.sender());
}

/// Fungsi mint tetap sama
public fun mint(
    treasury_cap: &mut TreasuryCap<RAJASOLO>,
    amount: u64,
    recipient: address,
    ctx: &mut TxContext,
) {
    let coin = coin::mint(treasury_cap, amount, ctx);
    transfer::public_transfer(coin, recipient);
}
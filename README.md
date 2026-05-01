# Tutorial 8 - Game Development

Repositori ini berisi implementasi polishing player movement dan balancing obstacles sebagai bagian dari pengerjaan Tutorial 8.

## Implementasi Sistem Gerakan & Partikel

Menurut pendapat saya, pembaruan pada sistem pergerakan pemain (menggunakan `lerp` untuk akselerasi dan deselerasi) serta penambahan partikel saat berlari sangat meningkatkan kualitas "game feel". 

1.  **Akselerasi & Deselerasi**: Penggunaan `lerp` memberikan bobot (weight) pada karakter, sehingga gerakan tidak terasa kaku atau instan. Ini membuat kontrol terasa lebih responsif dan alami.
2.  **Partikel**: Visual feedback berupa partikel di kaki pemain memberikan efek "juice" yang sangat krusial dalam game development. Hal ini memberikan kesan bahwa karakter benar-benar berinteraksi dengan permukaan lantai, meningkatkan imersi dan kualitas visual secara keseluruhan.

## Balancing & Spawn Rate

-   **Spawn Rate**: Saya memilih nilai default **2.0 detik**. Nilai ini memberikan tantangan yang cukup (steady stream of obstacles) namun tetap memberikan ruang bagi pemain untuk bereaksi dan melompat.

## Proses Pengerjaan

Proses pengerjaan tutorial ini mengikuti panduan. Namun, dikarenakan proyek ini dibangun menggunakan basis **tutorial-6-template** (bukan template tutorial 8), saya melakukan implementasi mandiri untuk sistem **Enemy Spawner** dan **Rat Enemy** agar sesuai dengan struktur proyek yang sudah ada. 


## Referensi

-   **Kenney Assets**: [Platformer Pack PNG](https://kenney.nl/assets/platformer-pack-png) (Aset Sprite).
-   **Godot Engine Documentation**: [GPUParticles2D](https://docs.godotengine.org/en/stable/classes/class_gpuparticles2d.html).
-   **Game Programming Patterns**: Konsep "Object Spawning" dan "Game Juice".

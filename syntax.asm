.data
    welcome: .asciiz "IF-49-05 Kelompok 1\nM Balangga Da Barri Amroe\t103012500107\nMuhammad Fauzi Ramadhan\t103012500241\nMirza Zulfadhli Amin\t103012500093\nFanujiya Kidna Khasal\t103012530060"
    input1: .asciiz "\n\nMasukkan angka 1001 untuk keluar\nMasukkan bilangan pertama: "
    input2: .asciiz "Masukkan bilangan kedua: "
    goodbye: .asciiz "\nTerdeteksi angka 1001. Program berhenti..."
    errmessage1: .asciiz "\nAngka harus positif"
    errmessage2: .asciiz "\nAngka harus sama"
    result: .asciiz "\nHasil perhitungan: "
    kategori: .asciiz "\nKategori: "
    katkecil: .asciiz "BUJUR SANGKAR KECIL"
    katsedang: .asciiz "BUJUR SANGKAR SEDANG"
    katbesar: .asciiz "BUJUR SANGKAR BESAR"

.text
main:
    li $v0, 4                   # cetak nama anggota kelompok
    la $a0, welcome
    syscall
    li $s0, 1001                # simpan 1001 ke $s0

program:                        # program utama (looping)
    jal masukan                 
    jal proses
    jal keluaran
    j program

masukan:
    li $v0, 4                   # tampilkan string input1
    la $a0, input1              
    syscall
    li $v0, 5                   # terima input angka pertama
    syscall
    beq $v0, $s0, exit          # jika input = 1001 program keluar
    blez $v0, error1            # cek jika angka tidak positif
    add $s1, $v0, $zero         # simpan hasil input ke $s1
    li $v0, 4                   # tampilkan string input2
    la $a0, input2
    syscall
    li $v0, 5                   # terima input angka kedu
    syscall
    blez $v0, error1            # cek jika angka tidak positif
    bne $s1, $v0, error2        # cek bila angka tidak sama
    add $s2, $v0, $zero         # simpan hasil input ke $s2
    jr $ra                      # kembali ke program utama

error1:
    li $v0, 4                   # tampilkan error angka harus positif
    la $a0, errmessage1
    syscall
    j masukan                   # kembali ke label masukan

error2:
    li $v0, 4                   # tampilkan error angka harus sama
    la $a0, errmessage2
    syscall
    j masukan                   # kembali ke label masukan

proses:
    addi $sp, $sp, -4           # tambah $sp (stack pointer) dengan -4 / kurangi 4
    sw $ra, 0($sp)              # simpan return address ke stack pointer (karena akan memanggil prosedur lain)
    li $v1, 0                   # inisialisasi hasil
    add $t0, $s2, $zero         # simpan sisi 2 ke $t0 (cadangan supaya nilai asli tidak hilang)
    jal multiply                # panggil prosedur perkalian
    jal jenis                   # panggil prosedur penentu jenis bujursangkar
    lw $ra, 0($sp)              # ambil kembali return address
    addi $sp, $sp, 4            # tambah $sp (stack pointer) dengan 4 (kembali semula)
    jr $ra                      # kembali ke program utama

multiply:
    add $v1, $v1, $s1           # tambahkan hasil dengan angka pertama ($s1)
    addi $t0, $t0, -1           # decrement $t0
    bne $t0, $zero, multiply    # jika $t0 belum 0 maka ulangi
    jr $ra                      # jika $t0 sudah 0 maka kembali ke prosedur 'proses'

jenis:
    slti $t0, $v1, 500          # cek jika luas kurang dari 500
    bne $t0, $zero, kecil       # jika 1 (tidak sama dgn 0) maka masuk kecil
    slti $t0, $v1, 1000         # cek jika luas kurang dari 1000
    bne $t0, $zero, sedang      # jika 1 (tidak sama dgn 0) maka masuk sedang
    j besar                     # jika tidak terpenuhi semuanya maka masuk besar

kecil:
    li $t9, 1                   # simpan 1 ke $t9 (kategorikan sebagai jenis kecil)
    jr $ra                      # kembali ke prosedur 'proses'

sedang:
    li $t9, 2                   # simpan 2 ke $t9 (kategorikan sebagai jenis sedang)
    jr $ra                      # kembali ke prosedur 'proses'

besar:
    li $t9, 3                   # simpan 3 ke $t9 (kategorikan sebagai jenis besar)
    jr $ra                      # kembali ke prosedur 'proses'

keluaran:
    li $v0, 4                   # cetak string 'hasil perhitunga: '
    la $a0, result              
    syscall
    li $v0, 1                   # cetak angka hasil perhitungan
    add $a0, $v1, $zero
    syscall
    li $v0, 4                   # cetak string 'kategori bujur sangakr: '
    la $a0, kategori
    syscall
    li $t1, 1                   # masukkan 1 ke $t1 untuk dibandingkan
    li $t2, 2                   # masukkan 2 ke $t2 untuk dibandingkan
    beq $t9, $t1, cetakkecil
    beq $t9, $t2, cetaksedang
    j cetakbesar

cetakkecil:
    la $a0, katkecil            # cetak kecil
    syscall
    jr $ra                      # kembali ke program utama

cetaksedang:
    la $a0, katsedang           # cetak sedang
    syscall
    jr $ra                      # kembali ke program utama

cetakbesar:
    la $a0, katbesar            # cetak besar
    syscall
    jr $ra                      # kembali ke program utama

exit:
    li $v0, 4                   # cetak string 'program berhenti'
    la $a0, goodbye
    syscall
    li $v0, 10                  # masukkan syscall 10: exit
    syscall

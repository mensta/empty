(module
  (type (;0;) (func (param i32) (result i32)))
  (type (;1;) (func (param i32 i32 i32) (result i32)))
  (type (;2;) (func (result i32)))
  (type (;3;) (func))
  (type (;4;) (func (param i32 i64 i32) (result i64)))
  (type (;5;) (func (param i32 i32 i32 i32) (result i32)))
  (type (;6;) (func (param i32 i32 i32)))
  (type (;7;) (func (param i32 i64 i32 i32) (result i32)))
  (type (;8;) (func (param i32 i32 i32 i32 i32)))
  (type (;9;) (func (param i32 i32) (result i32)))
  (type (;10;) (func (param i32)))
  (type (;11;) (func (param i32 i32)))
  (import "wasi_snapshot_preview1" "fd_write" (func (;0;) (type 5)))
  (import "env" "_abort_js" (func (;1;) (type 3)))
  (import "wasi_snapshot_preview1" "fd_close" (func (;2;) (type 0)))
  (import "wasi_snapshot_preview1" "fd_seek" (func (;3;) (type 7)))
  (import "env" "emscripten_resize_heap" (func (;4;) (type 0)))
  (func (;5;) (type 3)
    call 24)
  (func (;6;) (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i32.const 6670
    i32.const 27
    i32.store8
    i32.const 6666
    i32.const -385875966
    i32.store align=2
    i32.const 6658
    i64.const 2312035458701651801
    i64.store align=2
    i32.const 6650
    i64.const 2336844621312
    i64.store align=2
    i32.const 6642
    i64.const 2956819097856
    i64.store align=2
    i32.const 6634
    i64.const 5303898734592
    i64.store align=2
    i32.const 6626
    i64.const 347596307470360598
    i64.store align=2
    i32.const 6618
    i64.const -3787286326454255616
    i64.store align=2
    i32.const 6610
    i64.const 347596307470222546
    i64.store align=2
    i32.const 6602
    i64.const -1326907392
    i64.store align=2
    i32.const 6594
    i64.const 153147058275549184
    i64.store align=2
    i32.const 6586
    i64.const 1357798076055556
    i64.store align=2
    i32.const 6578
    i64.const -3252750119635640298
    i64.store align=2
    i32.const 6574
    i32.const -1
    i32.store align=2
    i32.const 6573
    i32.const 176
    i32.store8
    i32.const 6567
    i32.const 6287193
    i32.store align=1
    i32.const 6559
    i64.const 2336840804608
    i64.store align=1
    i32.const 6551
    i64.const 598232226529280
    i64.store align=1
    i32.const 6543
    i64.const 332405554149076
    i64.store align=1
    i32.const 6535
    i64.const 90093649920
    i64.store align=1
    i32.const 6527
    i64.const 770348632745447674
    i64.store align=1
    i32.const 6522
    i32.const 176
    i32.store8
    i32.const 6520
    i32.const 59648
    i32.store16
    i32.const 6512
    i64.const 5299989643325
    i64.store
    i32.const 6504
    i64.const -1224979098484615226
    i64.store
    i32.const 6496
    i64.const 8358680118476290053
    i64.store
    i32.const 6488
    i64.const 8350411481447143674
    i64.store
    i32.const 6480
    i64.const -3975552571060192542
    i64.store
    i32.const 6472
    i64.const -6989586621259921196
    i64.store
    i32.const 6464
    i64.const 72930555261
    i64.store
    i32.const 6456
    i64.const -2338206636263216896
    i64.store
    i32.const 6448
    i64.const 9701405491200
    i64.store
    i32.const 6440
    i64.const 4779448497405952
    i64.store
    i32.const 6432
    i64.const 2483559805747200
    i64.store
    i32.const 6424
    i64.const 1223570888692233477
    i64.store
    i32.const 6416
    i64.const 8358574255771752698
    i64.store
    i32.const 6408
    i64.const 1290562768218673919
    i64.store
    i32.const 6400
    i64.const -6989586621259968023
    i64.store
    i32.const 6392
    i64.const 20718354432
    i64.store
    i32.const 6384
    i64.const 153147676097600239
    i64.store
    i32.const 6376
    i64.const -7284543913984
    i64.store
    i32.const 6368
    i64.const 154273348578902016
    i64.store
    i32.const 6360
    i64.const 332405554149076
    i64.store
    i32.const 6352
    i64.const 90093649920
    i64.store
    i32.const 6344
    i64.const 482118256593735930
    i64.store
    i32.const 6338
    i32.const 45289
    i32.store16
    i32.const 6334
    i32.const 548
    i32.store align=2
    i32.const 6326
    i64.const 1642534974938349568
    i64.store align=2
    i32.const 6318
    i64.const 332405554149076
    i64.store align=2
    i32.const 6310
    i64.const 90093649920
    i64.store align=2
    i32.const 6302
    i64.const 482118256593735930
    i64.store align=2
    i32.const 6297
    i32.const 176
    i32.store8
    i32.const 6295
    i32.const 59648
    i32.store16 align=1
    i32.const 6287
    i64.const 602631156269055
    i64.store align=1
    i32.const 6285
    i32.const 45259
    i32.store16 align=1
    i32.const 6281
    i32.const 1885011968
    i32.store align=1
    i32.const 6273
    i64.const 332405554149076
    i64.store align=1
    i32.const 6265
    i64.const 90093649920
    i64.store align=1
    i32.const 6257
    i64.const 482118256593735930
    i64.store align=1
    i32.const 6245
    i64.const -5702708316925189098
    i64.store align=1
    i32.const 6241
    i32.const -1
    i32.store align=1
    i32.const 6239
    i32.const 45068
    i32.store16 align=1
    i32.const 6235
    i32.const -614793216
    i32.store align=1
    i32.const 6227
    i64.const 332405554149076
    i64.store align=1
    i32.const 6219
    i64.const 90093649920
    i64.store align=1
    i32.const 6211
    i64.const 482118256593735930
    i64.store align=1
    i32.const 6206
    i32.const 176
    i32.store8
    i32.const 6198
    i64.const -1326907392
    i64.store align=2
    i32.const 6190
    i64.const 154272858745340448
    i64.store align=2
    i32.const 6182
    i64.const 1602092293978812782
    i64.store align=2
    i32.const 6174
    i64.const -4479386784524664832
    i64.store align=2
    i32.const 6166
    i64.const 4779340084543488
    i64.store align=2
    i32.const 6158
    i64.const 1223571267895413253
    i64.store align=2
    i32.const 6150
    i64.const 8343056920797511680
    i64.store align=2
    i32.const 6142
    i64.const 635803593877754106
    i64.store align=2
    i32.const 6134
    i64.const -3999740826144997368
    i64.store align=2
    i32.const 6126
    i64.const -3254976630680913153
    i64.store align=2
    i32.const 6118
    i64.const 525094854795137513
    i64.store align=2
    i32.const 6113
    i32.const 210
    i32.store8
    i32.const 6111
    i32.const 4585
    i32.store16 align=1
    i32.const 6106
    i32.const 210
    i32.store8
    i32.const 6102
    i32.const -883228672
    i32.store align=2
    i32.const 6094
    i64.const 4836005181519616
    i64.store align=2
    i32.const 6086
    i64.const 4058005897216
    i64.store align=2
    i32.const 6078
    i64.const 1511753721401315578
    i64.store align=2
    i32.const 6072
    i32.const 45094
    i32.store16
    i32.const 6068
    i32.const -385875966
    i32.store
    i32.const 6060
    i64.const 2312253992878461301
    i64.store align=4
    i32.const 6052
    i64.const -5451319879108602880
    i64.store align=4
    i32.const 6044
    i64.const 23064258084864
    i64.store align=4
    i32.const 6036
    i64.const 1357659375927296
    i64.store align=4
    i32.const 6028
    i64.const 5904450069725184
    i64.store align=4
    i32.const 6020
    i64.const 347621388288843525
    i64.store align=4
    i32.const 6012
    i64.const 8331377835660343967
    i64.store align=4
    i32.const 6004
    i64.const 107290231264
    i64.store align=4
    i32.const 5996
    i64.const 7738597528853020672
    i64.store align=4
    i32.const 5988
    i64.const 2088156199588470010
    i64.store align=4
    i32.const 5980
    i64.const 21195456512
    i64.store align=4
    i32.const 5972
    i64.const 153147518643863552
    i64.store align=4
    i32.const 5964
    i64.const 121853376148414486
    i64.store align=4
    i32.const 5960
    i32.const -1
    i32.store
    i32.const 5959
    i32.const 176
    i32.store8
    i32.const 5951
    i64.const 145743675392
    i64.store align=1
    i32.const 5943
    i64.const 687861430401323969
    i64.store align=1
    i32.const 5939
    i32.const -1
    i32.store align=1
    i32.const 5931
    i64.const 414631723234492416
    i64.store align=1
    i32.const 5929
    i32.const 11858
    i32.store16 align=1
    i32.const 5925
    i32.const 855218432
    i32.store align=1
    i32.const 5917
    i64.const 11754587291648
    i64.store align=1
    i32.const 5909
    i64.const 1511753721401315578
    i64.store align=1
    i32.const 5903
    i32.const 45073
    i32.store16 align=1
    i32.const 5895
    i64.const -1657324653744065775
    i64.store align=1
    i32.const 5887
    i64.const -1657324653744090789
    i64.store align=1
    i32.const 5881
    i32.const 11858
    i32.store16 align=1
    i32.const 5877
    i32.const 855218432
    i32.store align=1
    i32.const 5869
    i64.const 11754587291648
    i64.store align=1
    i32.const 5861
    i64.const 1511753721401315578
    i64.store align=1
    i32.const 5855
    i32.const 45139
    i32.store16 align=1
    i32.const 5847
    i64.const 1290562768254015169
    i64.store align=1
    i32.const 5843
    i32.const -1
    i32.store align=1
    i32.const 5842
    i32.const 5
    i32.store8
    i32.const 5840
    i32.const 4443
    i32.store16
    i32.const 5834
    i32.const 11858
    i32.store16
    i32.const 5830
    i32.const 855218432
    i32.store align=2
    i32.const 5822
    i64.const 11754587291648
    i64.store align=2
    i32.const 5814
    i64.const 1511753721401315578
    i64.store align=2
    i32.const 5809
    i32.const 176
    i32.store8
    i32.const 5805
    i32.const 31
    i32.store align=1
    i32.const 5797
    i64.const 360287970206744576
    i64.store align=1
    i32.const 5789
    i64.const 1389065437970976
    i64.store align=1
    i32.const 5781
    i64.const 1642448270548533936
    i64.store align=1
    i32.const 5777
    i32.const -1
    i32.store align=1
    i32.const 5775
    i32.const 45259
    i32.store16 align=1
    i32.const 5767
    i64.const 8136034201821827671
    i64.store align=1
    i32.const 5759
    i64.const -3763193161572388517
    i64.store align=1
    i32.const 5751
    i64.const -6627763861805531136
    i64.store align=1
    i32.const 5743
    i64.const 1357480248475676
    i64.store align=1
    i32.const 5735
    i64.const -368712527065907196
    i64.store align=1
    i32.const 5727
    i64.const -3269894804445791489
    i64.store align=1
    i32.const 5719
    i64.const -781790545789644311
    i64.store align=1
    i32.const 5714
    i32.const 210
    i32.store8
    i32.const 5712
    i32.const 4585
    i32.store16
    i32.const 5706
    i32.const 54015
    i32.store16
    i32.const 5702
    i32.const -1185423873
    i32.store align=2
    i32.const 5694
    i64.const 392870660805754880
    i64.store align=2
    i32.const 5686
    i64.const 1223309941209563144
    i64.store align=2
    i32.const 5678
    i64.const -3260103842380906480
    i64.store align=2
    i32.const 5670
    i64.const -427304303414212398
    i64.store align=2
    i32.const 5662
    i64.const -1657324653676926720
    i64.store align=2
    i32.const 5654
    i64.const 598232228223831
    i64.store align=2
    i32.const 5646
    i64.const -3763193161572388517
    i64.store align=2
    i32.const 5638
    i64.const -6627763861805531136
    i64.store align=2
    i32.const 5630
    i64.const 1357480248475676
    i64.store align=2
    i32.const 5622
    i64.const -368712527065907196
    i64.store align=2
    i32.const 5614
    i64.const -3269894804445791489
    i64.store align=2
    i32.const 5606
    i64.const -781790545789644311
    i64.store align=2
    i32.const 5601
    i32.const 210
    i32.store8
    i32.const 5599
    i32.const 4585
    i32.store16 align=1
    i32.const 5594
    i32.const 210
    i32.store8
    i32.const 5590
    i32.const -4630563
    i32.store align=2
    i32.const 5582
    i64.const -70522943019155456
    i64.store align=2
    i32.const 5574
    i64.const 4778554457849856
    i64.store align=2
    i32.const 5566
    i64.const 635783565707051008
    i64.store align=2
    i32.const 5565
    i32.const 16
    i32.store8
    i32.const 5561
    i32.const -99489536
    i32.store align=1
    i32.const 5553
    i64.const 9701945245698
    i64.store align=1
    i32.const 5545
    i64.const 2600522021062451222
    i64.store align=1
    i32.const 5541
    i32.const -1
    i32.store align=1
    i32.const 5539
    i32.const 45172
    i32.store16 align=1
    i32.const 5531
    i64.const 926590334564041938
    i64.store align=1
    i32.const 5527
    i32.const -1
    i32.store align=1
    i32.const 5525
    i32.const 45143
    i32.store16 align=1
    i32.const 5517
    i64.const -3763193161572388517
    i64.store align=1
    i32.const 5509
    i64.const -6627763861805531136
    i64.store align=1
    i32.const 5501
    i64.const 1357480248475676
    i64.store align=1
    i32.const 5493
    i64.const -368712527065907196
    i64.store align=1
    i32.const 5485
    i64.const -3269894804445791489
    i64.store align=1
    i32.const 5477
    i64.const -781790545789644311
    i64.store align=1
    i32.const 5472
    i32.const 210
    i32.store8
    i32.const 5470
    i32.const 4585
    i32.store16
    i32.const 5465
    i32.const 210
    i32.store8
    i32.const 5463
    i32.const 65465
    i32.store16 align=1
    i32.const 5455
    i64.const 6331497050034784468
    i64.store align=1
    i32.const 5447
    i64.const 72914954496
    i64.store align=1
    i32.const 5439
    i64.const 9701287318528
    i64.store align=1
    i32.const 5431
    i64.const 18666228350976
    i64.store align=1
    i32.const 5423
    i64.const 2483697982898724
    i64.store align=1
    i32.const 5415
    i64.const 1650850738443654656
    i64.store align=1
    i32.const 5407
    i64.const 426538990305282
    i64.store align=1
    i32.const 5399
    i64.const 2312258659561767344
    i64.store align=1
    i32.const 5391
    i64.const -3757153277901273902
    i64.store align=1
    i32.const 5387
    i32.const -1
    i32.store align=1
    i32.const 5386
    i32.const 176
    i32.store8
    i32.const 5384
    i32.const 9961
    i32.store16
    i32.const 5376
    i64.const 2336837271552
    i64.store
    i32.const 5368
    i64.const 613880530834132
    i64.store
    i32.const 5360
    i64.const 90093649920
    i64.store
    i32.const 5352
    i64.const 338003068517880058
    i64.store
    i32.const 5347
    i32.const 176
    i32.store8
    i32.const 5339
    i64.const 317542367232
    i64.store align=1
    i32.const 5331
    i64.const 687861430396072099
    i64.store align=1
    i32.const 5323
    i64.const 4955774957815267328
    i64.store align=1
    i32.const 5315
    i64.const 895355507570432
    i64.store align=1
    i32.const 5307
    i64.const 10655075663872
    i64.store align=1
    i32.const 5299
    i64.const 1511753721401315578
    i64.store align=1
    i32.const 5294
    i32.const 176
    i32.store8
    i32.const 5290
    i32.const -385875966
    i32.store align=2
    i32.const 5282
    i64.const 2312055002748674375
    i64.store align=2
    i32.const 5274
    i64.const 8754440719801778176
    i64.store align=2
    i32.const 5266
    i64.const 1799925823436757242
    i64.store align=2
    i32.const 5258
    i64.const -8647137147129071
    i64.store align=2
    i32.const 5250
    i64.const -1657324662724357655
    i64.store align=2
    i32.const 5242
    i64.const 37882953728
    i64.store align=2
    i32.const 5234
    i64.const 2283451528924299264
    i64.store align=2
    i32.const 5226
    i64.const 895355507570432
    i64.store align=2
    i32.const 5218
    i64.const 10655075663872
    i64.store align=2
    i32.const 5210
    i64.const 1511753721401315578
    i64.store align=2
    i32.const 5204
    i32.const 45289
    i32.store16
    i32.const 5196
    i64.const 2336832472691
    i64.store align=4
    i32.const 5188
    i64.const -8647137147128929
    i64.store align=4
    i32.const 5180
    i64.const 107283939328
    i64.store align=4
    i32.const 5172
    i64.const 7031376344217982
    i64.store align=4
    i32.const 5164
    i64.const 392677284936417288
    i64.store align=4
    i32.const 5156
    i64.const -3309608064931329838
    i64.store align=4
    i32.const 5148
    i64.const 4955774957815267328
    i64.store align=4
    i32.const 5140
    i64.const 895355507570432
    i64.store align=4
    i32.const 5132
    i64.const 10655075663872
    i64.store align=4
    i32.const 5124
    i64.const 1511753721401315578
    i64.store align=4
    i32.const 5116
    i64.const 2968059904
    i64.store align=4
    i32.const 5108
    i64.const 153146652930342881
    i64.store align=4
    i32.const 5100
    i64.const 5150286210754609152
    i64.store align=4
    i32.const 5092
    i64.const 7030960247799832
    i64.store align=4
    i32.const 5084
    i64.const -360321748069120653
    i64.store align=4
    i32.const 5076
    i64.const 1290562768218935825
    i64.store align=4
    i32.const 5068
    i64.const -1657324662724362240
    i64.store align=4
    i32.const 5060
    i64.const 8919238324519173
    i64.store align=4
    i32.const 5052
    i64.const 133227872256
    i64.store align=4
    i32.const 5044
    i64.const 73464968970891097
    i64.store align=4
    i32.const 5036
    i64.const 2336844611584
    i64.store align=4
    i32.const 5028
    i64.const 475864581734400
    i64.store align=4
    i32.const 5020
    i64.const 1458305460966100
    i64.store align=4
    i32.const 5012
    i64.const 90093649920
    i64.store align=4
    i32.const 5004
    i64.const 554175850631663866
    i64.store align=4
    i32.const 4999
    i32.const 176
    i32.store8
    i32.const 4991
    i64.const -1328863511
    i64.store align=1
    i32.const 4983
    i64.const 20709048320
    i64.store align=1
    i32.const 4975
    i64.const 3710105274676948
    i64.store align=1
    i32.const 4967
    i64.const 90093649920
    i64.store align=1
    i32.const 4959
    i64.const 121830286404096250
    i64.store align=1
    i32.const 4954
    i32.const 176
    i32.store8
    i32.const 4950
    i32.const -385875966
    i32.store align=2
    i32.const 4942
    i64.const 2312035458708336384
    i64.store align=2
    i32.const 4934
    i64.const 10495932470721
    i64.store align=2
    i32.const 4930
    i32.const -1
    i32.store align=2
    i32.const 4929
    i32.const 5
    i32.store8
    i32.const 4921
    i64.const -4363124531452182528
    i64.store align=1
    i32.const 4919
    i32.const 11858
    i32.store16 align=1
    i32.const 4915
    i32.const 855242496
    i32.store align=1
    i32.const 4907
    i64.const 9555564036096
    i64.store align=1
    i32.const 4899
    i64.const 1511753721401315578
    i64.store align=1
    i32.const 4893
    i32.const 45073
    i32.store16 align=1
    i32.const 4889
    i32.const 995819520
    i32.store align=1
    i32.const 4881
    i64.const 2021255414387412
    i64.store align=1
    i32.const 4873
    i64.const 90093649920
    i64.store align=1
    i32.const 4865
    i64.const 770348632745447674
    i64.store align=1
    i32.const 4860
    i32.const 176
    i32.store8
    i32.const 4856
    i32.const -385875966
    i32.store
    i32.const 4848
    i64.const 2312161976548786176
    i64.store
    i32.const 4840
    i64.const 2021255414387412
    i64.store
    i32.const 4832
    i64.const 90093649920
    i64.store
    i32.const 4824
    i64.const 770348632745447674
    i64.store
    i32.const 4819
    i32.const 176
    i32.store8
    i32.const 4811
    i64.const -1657324653744090789
    i64.store align=1
    i32.const 4805
    i32.const 11858
    i32.store16 align=1
    i32.const 4801
    i32.const 855242496
    i32.store align=1
    i32.const 4793
    i64.const 9555564036096
    i64.store align=1
    i32.const 4785
    i64.const 1511753721401315578
    i64.store align=1
    i32.const 4773
    i64.const -5764607522513813504
    i64.store align=1
    i32.const 4765
    i64.const 286972535265263
    i64.store align=1
    i32.const 4757
    i64.const 21189623808
    i64.store align=1
    i32.const 4749
    i64.const 1048149400590963649
    i64.store align=1
    i32.const 4745
    i32.const -1
    i32.store align=1
    i32.const 4737
    i64.const 414632333119848456
    i64.store align=1
    i32.const 4729
    i64.const -3309608064931191786
    i64.store align=1
    i32.const 4721
    i64.const 8291664575175205910
    i64.store align=1
    i32.const 4713
    i64.const 1290562768218935891
    i64.store align=1
    i32.const 4705
    i64.const 1290562768254277313
    i64.store align=1
    i32.const 4701
    i32.const -1
    i32.store align=1
    i32.const 4700
    i32.const 5
    i32.store8
    i32.const 4696
    i32.const 300482560
    i32.store
    i32.const 4688
    i64.const 2482697255526149
    i64.store
    i32.const 4680
    i64.const 4378853376
    i64.store
    i32.const 4672
    i64.const 355600752120570902
    i64.store
    i32.const 4664
    i64.const -3808356434894999487
    i64.store
    i32.const 4663
    i32.const 82
    i32.store8
    i32.const 4659
    i32.const 855242452
    i32.store align=1
    i32.const 4651
    i64.const 90093649920
    i64.store align=1
    i32.const 4643
    i64.const 121830286404096250
    i64.store align=1
    i32.const 4638
    i32.const 176
    i32.store8
    i32.const 4633
    i32.const 46
    i32.store8
    i32.const 4625
    i64.const -3800515464434944300
    i64.store align=1
    i32.const 4617
    i64.const 90093649920
    i64.store align=1
    i32.const 4609
    i64.const 121830286404096250
    i64.store align=1
    i32.const 4604
    i32.const 176
    i32.store8
    i32.const 4600
    i32.const -1
    i32.store
    i32.const 4599
    i32.const 176
    i32.store8
    i32.const 4594
    i32.const 46
    i32.store8
    i32.const 4592
    i32.const 28754
    i32.store16
    i32.const 4588
    i32.const 855242452
    i32.store
    i32.const 4580
    i64.const 90093649920
    i64.store align=4
    i32.const 4572
    i64.const 121830286404096250
    i64.store align=4
    i32.const 4566
    i32.const 45275
    i32.store16
    i32.const 4561
    i32.const 46
    i32.store8
    i32.const 4553
    i64.const -3523215360
    i64.store align=1
    i32.const 4545
    i64.const 355600752120431826
    i64.store align=1
    i32.const 4537
    i64.const -3786160593665259218
    i64.store align=1
    i32.const 4533
    i32.const -1
    i32.store align=1
    i32.const 4532
    i32.const 46
    i32.store8
    i32.const 4530
    i32.const 52050
    i32.store16
    i32.const 4526
    i32.const 855242496
    i32.store align=2
    i32.const 4518
    i64.const 4058005897216
    i64.store align=2
    i32.const 4510
    i64.const 1511753721401315578
    i64.store align=2
    i32.const 4505
    i32.const 176
    i32.store8
    i32.const 4501
    i32.const -1
    i32.store align=1
    i32.const 4500
    i32.const 176
    i32.store8
    i32.const 4494
    i32.const 3993344
    i32.store align=2
    i32.const 4486
    i64.const 10496218169344
    i64.store align=2
    i32.const 4478
    i64.const 2584205367834368
    i64.store align=2
    i32.const 4470
    i64.const 7356540780544
    i64.store align=2
    i32.const 4462
    i64.const 1511753721401315578
    i64.store align=2
    i32.const 4454
    i64.const 2968059904
    i64.store align=2
    i32.const 4446
    i64.const 1356797348703727
    i64.store align=2
    i32.const 4438
    i64.const 6413125869456480218
    i64.store align=2
    i32.const 4432
    i32.const 11858
    i32.store16
    i32.const 4428
    i32.const 855216852
    i32.store
    i32.const 4420
    i64.const 90093649920
    i64.store align=4
    i32.const 4412
    i64.const 410060662555807994
    i64.store align=4
    i32.const 4400
    i64.const -5747156074478063552
    i64.store
    i32.const 4394
    i32.const 11858
    i32.store16
    i32.const 4390
    i32.const 855216852
    i32.store align=2
    i32.const 4382
    i64.const 90093649920
    i64.store align=2
    i32.const 4374
    i64.const 410060662555807994
    i64.store align=2
    i32.const 4369
    i32.const 176
    i32.store8
    i32.const 4365
    i32.const 86
    i32.store align=1
    i32.const 4357
    i64.const -1224979098484619693
    i64.store align=1
    i32.const 4349
    i64.const -7655745802861084673
    i64.store align=1
    i32.const 4341
    i64.const -3772803885233401367
    i64.store align=1
    i32.const 4333
    i64.const 37884127488
    i64.store align=1
    i32.const 4325
    i64.const 9702317775793
    i64.store align=1
    i32.const 4317
    i64.const 2667664875047616512
    i64.store align=1
    i32.const 4309
    i64.const 935079565057851404
    i64.store align=1
    i32.const 4301
    i64.const -427304303414213422
    i64.store align=1
    i32.const 4293
    i64.const -4534587163576105774
    i64.store align=1
    i32.const 4285
    i64.const 8291664575175066834
    i64.store align=1
    i32.const 4277
    i64.const 1280992618131771099
    i64.store align=1
    i32.const 4269
    i64.const 392677284936417288
    i64.store align=1
    i32.const 4261
    i64.const -3309608064931329838
    i64.store align=1
    i32.const 4253
    i64.const -57320078860520687
    i64.store align=1
    i32.const 4245
    i64.const -1657324662654627351
    i64.store align=1
    i32.const 4237
    i64.const 55741452777
    i64.store align=1
    i32.const 4229
    i64.const 20704249599
    i64.store align=1
    i32.const 4221
    i64.const -14737515176692975
    i64.store align=1
    i32.const 4213
    i64.const -1657324662724357655
    i64.store align=1
    i32.const 4205
    i64.const 37899678811
    i64.store align=1
    i32.const 4197
    i64.const -5682129363078152192
    i64.store align=1
    i32.const 4189
    i64.const 3652654551007232
    i64.store align=1
    i32.const 4181
    i64.const 935059872634832128
    i64.store align=1
    i32.const 4173
    i64.const 1120986464260
    i64.store align=1
    i32.const 4165
    i64.const -1199927825681869079
    i64.store align=1
    i32.const 4160
    i32.const 210
    i32.store8
    i32.const 6684
    i32.const 0
    i32.store
    i32.const 6676
    i32.const 0
    i32.store
    i32.const 6688
    i32.const 0
    i32.store
    i32.const 6571
    i32.const 0
    i32.store16 align=1
    i32.const 6523
    i32.const 0
    i32.store align=1
    i32.const 6340
    i32.const 0
    i32.store
    i32.const 6298
    i32.const 0
    i32.store align=2
    i32.const 6253
    i32.const 0
    i32.store align=1
    i32.const 6207
    i32.const 0
    i32.store align=1
    i32.const 6114
    i32.const 0
    i32.store align=2
    i32.const 6107
    i32.const 0
    i32.store align=1
    i32.const 6074
    i32.const 0
    i32.store align=2
    i32.const 5905
    i32.const 0
    i32.store align=1
    i32.const 5883
    i32.const 0
    i32.store align=1
    i32.const 5857
    i32.const 0
    i32.store align=1
    i32.const 5836
    i32.const 0
    i32.store
    i32.const 5810
    i32.const 0
    i32.store align=2
    i32.const 5715
    i32.const 0
    i32.store align=1
    i32.const 5708
    i32.const 0
    i32.store
    i32.const 5602
    i32.const 0
    i32.store align=2
    i32.const 5595
    i32.const 0
    i32.store align=1
    i32.const 5473
    i32.const 0
    i32.store align=1
    i32.const 5466
    i32.const 0
    i32.store align=2
    i32.const 5348
    i32.const 0
    i32.store
    i32.const 5295
    i32.const 0
    i32.store align=1
    i32.const 5206
    i32.const 0
    i32.store align=2
    i32.const 5000
    i32.const 0
    i32.store
    i32.const 4955
    i32.const 0
    i32.store align=1
    i32.const 4895
    i32.const 0
    i32.store align=1
    i32.const 4861
    i32.const 0
    i32.store align=1
    i32.const 4820
    i32.const 0
    i32.store
    i32.const 4807
    i32.const 0
    i32.store align=1
    i32.const 4781
    i32.const 0
    i32.store align=1
    i32.const 4639
    i32.const 0
    i32.store align=1
    i32.const 4634
    i32.const 0
    i32.store align=2
    i32.const 4605
    i32.const 0
    i32.store align=1
    i32.const 4595
    i32.const 0
    i32.store align=1
    i32.const 4568
    i32.const 0
    i32.store
    i32.const 4562
    i32.const 0
    i32.store align=2
    i32.const 4506
    i32.const 0
    i32.store align=2
    i32.const 4498
    i32.const 0
    i32.store16
    i32.const 4434
    i32.const 0
    i32.store align=2
    i32.const 4408
    i32.const 0
    i32.store
    i32.const 4396
    i32.const 0
    i32.store
    i32.const 4370
    i32.const 0
    i32.store align=2
    i32.const 4161
    i32.const 0
    i32.store align=1
    i32.const 6692
    i32.const 1089
    i32.store
    i32.const 6672
    i32.const 570180293
    i32.store
    i32.const 6704
    i32.const 393
    i32.store
    i32.const 6708
    i64.const 12884902383
    i64.store align=4
    i32.const 6716
    i64.const 743029342461
    i64.store align=4
    i32.const 6724
    i64.const 1602022801413
    i64.store align=4
    i32.const 6732
    i64.const 21474837010
    i64.store align=4
    i32.const 6740
    i64.const 2246267896301
    i64.store align=4
    i32.const 6748
    i64.const 1086626725895
    i64.store align=4
    i32.const 6756
    i64.const 274877906984
    i64.store align=4
    i32.const 6764
    i64.const 2246267896276
    i64.store align=4
    i32.const 6772
    i64.const 2117418876991
    i64.store align=4
    i32.const 6780
    i64.const 184683593880
    i64.store align=4
    i32.const 6788
    i64.const 773094113598
    i64.store align=4
    i32.const 6796
    i64.const 55834574869
    i64.store align=4
    i32.const 6804
    i64.const 188978561281
    i64.store align=4
    i32.const 6812
    i64.const 2516850835789
    i64.store align=4
    i32.const 6680
    i32.const 0
    i32.store
    i32.const 6684
    local.get 1
    i32.store
    i32.const 6676
    local.get 0
    i32.store
    i32.const 6688
    local.get 2
    i32.store
    i32.const 20
    local.set 7
    i32.const 123456
    local.set 2
    i32.const 4
    local.set 8
    block  ;; label = @1
      local.get 0
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      call 7
      local.set 2
      local.get 0
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      call 7
      local.set 8
      local.get 0
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      call 7
      local.set 7
    end
    local.get 5
    block (result i32)  ;; label = @1
      global.get 0
      i32.const 576
      i32.sub
      local.tee 4
      global.set 0
      local.get 4
      local.get 8
      i32.store offset=568
      local.get 4
      local.get 2
      i32.store offset=572
      local.get 4
      local.get 7
      i32.store offset=564
      call 22
      local.set 0
      call 22
      local.tee 3
      local.get 0
      i32.store offset=8
      local.get 3
      i32.const 0
      i32.store
      local.get 0
      local.get 3
      i32.store offset=4
      call 22
      local.tee 1
      local.get 3
      i32.store offset=8
      local.get 1
      i32.const 1
      i32.store
      local.get 3
      local.get 1
      i32.store offset=4
      call 22
      local.tee 6
      local.get 1
      i32.store offset=8
      local.get 6
      i32.const 2
      i32.store
      local.get 1
      local.get 6
      i32.store offset=4
      call 22
      local.tee 3
      local.get 6
      i32.store offset=8
      local.get 3
      i32.const 3
      i32.store
      local.get 3
      local.get 0
      i32.store offset=4
      local.get 6
      local.get 3
      i32.store offset=4
      local.get 0
      local.get 3
      i32.store offset=8
      i32.const 4144
      local.get 3
      i32.const 179285499
      i32.xor
      i32.store
      i32.const 4148
      local.get 3
      i32.const -179285500
      i32.or
      local.get 3
      i32.const -1
      i32.xor
      i32.const 179285499
      i32.or
      i32.add
      local.get 3
      i32.const 1
      i32.shl
      i32.const 358570998
      i32.xor
      i32.add
      i32.const 2
      i32.add
      i32.store
      local.get 4
      i32.const 4148
      i32.store offset=28
      local.get 4
      i32.const 6672
      i32.store offset=20
      local.get 4
      i32.const 4144
      i32.store offset=24
      local.get 4
      i32.const 6676
      i32.store offset=12
      local.get 4
      i32.const 6680
      i32.store offset=16
      local.get 4
      local.get 4
      i32.const 564
      i32.add
      i32.store offset=8
      local.get 4
      local.get 4
      i32.const 568
      i32.add
      i32.store offset=4
      local.get 4
      local.get 4
      i32.const 572
      i32.add
      i32.store
      local.get 4
      i32.const 32
      i32.add
      local.set 0
      i32.const 4160
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              block  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    block  ;; label = @41
                                                                                      block  ;; label = @42
                                                                                        block  ;; label = @43
                                                                                          block  ;; label = @44
                                                                                            block  ;; label = @45
                                                                                              block  ;; label = @46
                                                                                                block  ;; label = @47
                                                                                                  block  ;; label = @48
                                                                                                    block  ;; label = @49
                                                                                                      block  ;; label = @50
                                                                                                        block  ;; label = @51
                                                                                                          block  ;; label = @52
                                                                                                            block  ;; label = @53
                                                                                                              local.get 3
                                                                                                              i32.load8_u
                                                                                                              i32.const 5
                                                                                                              i32.sub
                                                                                                              br_table 45 (;@8;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 37 (;@16;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 48 (;@5;) 23 (;@30;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 16 (;@37;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 43 (;@10;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 13 (;@40;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 47 (;@6;) 51 (;@2;) 1 (;@52;) 51 (;@2;) 46 (;@7;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 22 (;@31;) 51 (;@2;) 51 (;@2;) 28 (;@25;) 51 (;@2;) 32 (;@21;) 33 (;@20;) 51 (;@2;) 51 (;@2;) 50 (;@3;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 42 (;@11;) 8 (;@45;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 25 (;@28;) 51 (;@2;) 11 (;@42;) 51 (;@2;) 27 (;@26;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 35 (;@18;) 51 (;@2;) 51 (;@2;) 31 (;@22;) 12 (;@41;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 15 (;@38;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 44 (;@9;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 34 (;@19;) 51 (;@2;) 36 (;@17;) 51 (;@2;) 51 (;@2;) 40 (;@13;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 5 (;@48;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 39 (;@14;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 20 (;@33;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 29 (;@24;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 0 (;@53;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 3 (;@50;) 51 (;@2;) 10 (;@43;) 51 (;@2;) 51 (;@2;) 9 (;@44;) 51 (;@2;) 7 (;@46;) 51 (;@2;) 51 (;@2;) 18 (;@35;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 41 (;@12;) 51 (;@2;) 24 (;@29;) 51 (;@2;) 51 (;@2;) 26 (;@27;) 51 (;@2;) 51 (;@2;) 4 (;@49;) 19 (;@34;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 38 (;@15;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 17 (;@36;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 21 (;@32;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 14 (;@39;) 6 (;@47;) 51 (;@2;) 2 (;@51;) 49 (;@4;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 51 (;@2;) 30 (;@23;) 51 (;@2;)
                                                                                                            end
                                                                                                            local.get 0
                                                                                                            i32.const 16
                                                                                                            i32.sub
                                                                                                            local.tee 1
                                                                                                            local.get 1
                                                                                                            i32.load
                                                                                                            local.get 0
                                                                                                            i32.load
                                                                                                            i32.add
                                                                                                            i32.store
                                                                                                            local.get 3
                                                                                                            i32.const 1
                                                                                                            i32.add
                                                                                                            local.set 3
                                                                                                            local.get 1
                                                                                                            local.set 0
                                                                                                            br 50 (;@2;)
                                                                                                          end
                                                                                                          local.get 0
                                                                                                          i32.const 16
                                                                                                          i32.sub
                                                                                                          local.tee 1
                                                                                                          local.get 1
                                                                                                          i32.load
                                                                                                          local.get 0
                                                                                                          i32.load
                                                                                                          i32.xor
                                                                                                          i32.store
                                                                                                          local.get 3
                                                                                                          i32.const 1
                                                                                                          i32.add
                                                                                                          local.set 3
                                                                                                          local.get 1
                                                                                                          local.set 0
                                                                                                          br 49 (;@2;)
                                                                                                        end
                                                                                                        local.get 0
                                                                                                        i32.const 16
                                                                                                        i32.sub
                                                                                                        local.tee 1
                                                                                                        local.get 1
                                                                                                        i32.load
                                                                                                        local.get 0
                                                                                                        i32.load
                                                                                                        i32.mul
                                                                                                        i32.store
                                                                                                        local.get 3
                                                                                                        i32.const 1
                                                                                                        i32.add
                                                                                                        local.set 3
                                                                                                        local.get 1
                                                                                                        local.set 0
                                                                                                        br 48 (;@2;)
                                                                                                      end
                                                                                                      local.get 0
                                                                                                      i32.const 16
                                                                                                      i32.sub
                                                                                                      local.tee 1
                                                                                                      local.get 1
                                                                                                      i32.load
                                                                                                      local.get 0
                                                                                                      i32.load
                                                                                                      i32.xor
                                                                                                      i32.store
                                                                                                      local.get 3
                                                                                                      i32.const 1
                                                                                                      i32.add
                                                                                                      local.set 3
                                                                                                      local.get 1
                                                                                                      local.set 0
                                                                                                      br 47 (;@2;)
                                                                                                    end
                                                                                                    local.get 0
                                                                                                    i32.const 16
                                                                                                    i32.sub
                                                                                                    local.tee 1
                                                                                                    local.get 1
                                                                                                    i32.load
                                                                                                    local.get 0
                                                                                                    i32.load
                                                                                                    i32.xor
                                                                                                    i32.store
                                                                                                    local.get 3
                                                                                                    i32.const 1
                                                                                                    i32.add
                                                                                                    local.set 3
                                                                                                    local.get 1
                                                                                                    local.set 0
                                                                                                    br 46 (;@2;)
                                                                                                  end
                                                                                                  local.get 0
                                                                                                  i32.const 16
                                                                                                  i32.sub
                                                                                                  local.tee 1
                                                                                                  local.get 1
                                                                                                  i32.load
                                                                                                  local.get 0
                                                                                                  i32.load
                                                                                                  i32.xor
                                                                                                  i32.store
                                                                                                  local.get 3
                                                                                                  i32.const 1
                                                                                                  i32.add
                                                                                                  local.set 3
                                                                                                  local.get 1
                                                                                                  local.set 0
                                                                                                  br 45 (;@2;)
                                                                                                end
                                                                                                local.get 0
                                                                                                i32.const 16
                                                                                                i32.sub
                                                                                                local.tee 1
                                                                                                local.get 1
                                                                                                i32.load
                                                                                                local.get 0
                                                                                                i32.load
                                                                                                i32.or
                                                                                                i32.store
                                                                                                local.get 3
                                                                                                i32.const 1
                                                                                                i32.add
                                                                                                local.set 3
                                                                                                local.get 1
                                                                                                local.set 0
                                                                                                br 44 (;@2;)
                                                                                              end
                                                                                              local.get 3
                                                                                              i32.const 1
                                                                                              i32.add
                                                                                              local.set 3
                                                                                              br 43 (;@2;)
                                                                                            end
                                                                                            local.get 0
                                                                                            i32.const 16
                                                                                            i32.sub
                                                                                            local.tee 1
                                                                                            local.get 1
                                                                                            i32.load
                                                                                            local.get 0
                                                                                            i32.load
                                                                                            i32.and
                                                                                            i32.store
                                                                                            local.get 3
                                                                                            i32.const 1
                                                                                            i32.add
                                                                                            local.set 3
                                                                                            local.get 1
                                                                                            local.set 0
                                                                                            br 42 (;@2;)
                                                                                          end
                                                                                          local.get 3
                                                                                          i32.const 1
                                                                                          i32.add
                                                                                          local.set 3
                                                                                          br 41 (;@2;)
                                                                                        end
                                                                                        local.get 0
                                                                                        i32.const 16
                                                                                        i32.sub
                                                                                        local.tee 1
                                                                                        local.get 1
                                                                                        i32.load
                                                                                        local.get 0
                                                                                        i32.load
                                                                                        i32.or
                                                                                        i32.store
                                                                                        local.get 3
                                                                                        i32.const 1
                                                                                        i32.add
                                                                                        local.set 3
                                                                                        local.get 1
                                                                                        local.set 0
                                                                                        br 40 (;@2;)
                                                                                      end
                                                                                      local.get 0
                                                                                      i32.load
                                                                                      local.get 0
                                                                                      i32.const 16
                                                                                      i32.sub
                                                                                      i32.load
                                                                                      i32.store
                                                                                      local.get 0
                                                                                      i32.const 32
                                                                                      i32.sub
                                                                                      local.set 0
                                                                                      local.get 3
                                                                                      i32.const 1
                                                                                      i32.add
                                                                                      local.set 3
                                                                                      br 39 (;@2;)
                                                                                    end
                                                                                    local.get 0
                                                                                    i32.const 0
                                                                                    local.get 0
                                                                                    i32.load
                                                                                    i32.sub
                                                                                    i32.store
                                                                                    local.get 3
                                                                                    i32.const 1
                                                                                    i32.add
                                                                                    local.set 3
                                                                                    br 38 (;@2;)
                                                                                  end
                                                                                  local.get 0
                                                                                  i32.const 16
                                                                                  i32.sub
                                                                                  local.tee 1
                                                                                  local.get 1
                                                                                  i32.load
                                                                                  local.get 0
                                                                                  i32.load
                                                                                  i32.mul
                                                                                  i32.store
                                                                                  local.get 3
                                                                                  i32.const 1
                                                                                  i32.add
                                                                                  local.set 3
                                                                                  local.get 1
                                                                                  local.set 0
                                                                                  br 37 (;@2;)
                                                                                end
                                                                                local.get 0
                                                                                i32.const 16
                                                                                i32.sub
                                                                                local.tee 1
                                                                                local.get 0
                                                                                i32.load
                                                                                local.get 1
                                                                                i32.load
                                                                                i32.sub
                                                                                i32.store
                                                                                local.get 3
                                                                                i32.const 1
                                                                                i32.add
                                                                                local.set 3
                                                                                local.get 1
                                                                                local.set 0
                                                                                br 36 (;@2;)
                                                                              end
                                                                              local.get 0
                                                                              i32.const 16
                                                                              i32.sub
                                                                              local.tee 1
                                                                              local.get 1
                                                                              i32.load
                                                                              local.get 0
                                                                              i32.load
                                                                              i32.sub
                                                                              i32.store
                                                                              local.get 3
                                                                              i32.const 1
                                                                              i32.add
                                                                              local.set 3
                                                                              local.get 1
                                                                              local.set 0
                                                                              br 35 (;@2;)
                                                                            end
                                                                            local.get 0
                                                                            local.get 4
                                                                            local.get 3
                                                                            i32.load offset=1
                                                                            i32.add
                                                                            i32.store offset=16
                                                                            local.get 3
                                                                            i32.const 5
                                                                            i32.add
                                                                            local.set 3
                                                                            local.get 0
                                                                            i32.const 16
                                                                            i32.add
                                                                            local.set 0
                                                                            br 34 (;@2;)
                                                                          end
                                                                          local.get 0
                                                                          local.get 0
                                                                          i32.load
                                                                          i32.load
                                                                          i32.store
                                                                          local.get 3
                                                                          i32.const 1
                                                                          i32.add
                                                                          local.set 3
                                                                          br 33 (;@2;)
                                                                        end
                                                                        local.get 0
                                                                        i32.const 16
                                                                        i32.sub
                                                                        local.tee 1
                                                                        local.get 1
                                                                        i32.load
                                                                        local.get 0
                                                                        i32.load
                                                                        i32.add
                                                                        i32.store
                                                                        local.get 3
                                                                        i32.const 1
                                                                        i32.add
                                                                        local.set 3
                                                                        local.get 1
                                                                        local.set 0
                                                                        br 32 (;@2;)
                                                                      end
                                                                      local.get 0
                                                                      i32.const 16
                                                                      i32.sub
                                                                      local.tee 1
                                                                      local.get 1
                                                                      i32.load
                                                                      local.get 0
                                                                      i32.load
                                                                      i32.xor
                                                                      i32.store
                                                                      local.get 3
                                                                      i32.const 1
                                                                      i32.add
                                                                      local.set 3
                                                                      local.get 1
                                                                      local.set 0
                                                                      br 31 (;@2;)
                                                                    end
                                                                    local.get 0
                                                                    i32.const 16
                                                                    i32.sub
                                                                    local.tee 1
                                                                    local.get 1
                                                                    i32.load
                                                                    local.get 0
                                                                    i32.load
                                                                    i32.add
                                                                    i32.store
                                                                    local.get 3
                                                                    i32.const 1
                                                                    i32.add
                                                                    local.set 3
                                                                    local.get 1
                                                                    local.set 0
                                                                    br 30 (;@2;)
                                                                  end
                                                                  local.get 3
                                                                  i32.load offset=1
                                                                  local.get 3
                                                                  i32.const 1
                                                                  i32.add
                                                                  i32.add
                                                                  local.set 3
                                                                  br 29 (;@2;)
                                                                end
                                                                local.get 0
                                                                i32.const 16
                                                                i32.sub
                                                                local.tee 1
                                                                local.get 1
                                                                i32.load
                                                                local.get 0
                                                                i32.load
                                                                i32.rem_s
                                                                i32.store
                                                                local.get 3
                                                                i32.const 1
                                                                i32.add
                                                                local.set 3
                                                                local.get 1
                                                                local.set 0
                                                                br 28 (;@2;)
                                                              end
                                                              local.get 3
                                                              i32.const 1
                                                              i32.add
                                                              local.set 3
                                                              br 27 (;@2;)
                                                            end
                                                            local.get 0
                                                            local.get 0
                                                            i32.load
                                                            i32.load
                                                            i32.store
                                                            local.get 3
                                                            i32.const 1
                                                            i32.add
                                                            local.set 3
                                                            br 26 (;@2;)
                                                          end
                                                          local.get 0
                                                          i32.const 16
                                                          i32.sub
                                                          local.tee 1
                                                          local.get 1
                                                          i32.load
                                                          local.get 0
                                                          i32.load
                                                          i32.sub
                                                          i32.store
                                                          local.get 3
                                                          i32.const 1
                                                          i32.add
                                                          local.set 3
                                                          local.get 1
                                                          local.set 0
                                                          br 25 (;@2;)
                                                        end
                                                        local.get 0
                                                        i32.const 16
                                                        i32.sub
                                                        local.tee 1
                                                        local.get 0
                                                        i32.load
                                                        local.get 1
                                                        i32.load
                                                        i32.lt_s
                                                        i32.store
                                                        local.get 3
                                                        i32.const 1
                                                        i32.add
                                                        local.set 3
                                                        local.get 1
                                                        local.set 0
                                                        br 24 (;@2;)
                                                      end
                                                      local.get 0
                                                      i32.const 16
                                                      i32.sub
                                                      local.tee 1
                                                      local.get 1
                                                      i32.load
                                                      local.get 0
                                                      i32.load
                                                      i32.add
                                                      i32.store
                                                      local.get 3
                                                      i32.const 1
                                                      i32.add
                                                      local.set 3
                                                      local.get 1
                                                      local.set 0
                                                      br 23 (;@2;)
                                                    end
                                                    local.get 0
                                                    i32.const 16
                                                    i32.sub
                                                    local.tee 1
                                                    local.get 1
                                                    i32.load
                                                    local.get 0
                                                    i32.load
                                                    i32.shl
                                                    i32.store
                                                    local.get 3
                                                    i32.const 1
                                                    i32.add
                                                    local.set 3
                                                    local.get 1
                                                    local.set 0
                                                    br 22 (;@2;)
                                                  end
                                                  local.get 0
                                                  local.get 3
                                                  i32.load offset=1
                                                  i32.store offset=16
                                                  local.get 3
                                                  i32.const 5
                                                  i32.add
                                                  local.set 3
                                                  local.get 0
                                                  i32.const 16
                                                  i32.add
                                                  local.set 0
                                                  br 21 (;@2;)
                                                end
                                                local.get 0
                                                i32.const 16
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                i32.load
                                                local.get 0
                                                i32.load
                                                i32.add
                                                i32.store
                                                local.get 3
                                                i32.const 1
                                                i32.add
                                                local.set 3
                                                local.get 1
                                                local.set 0
                                                br 20 (;@2;)
                                              end
                                              local.get 0
                                              i32.const 16
                                              i32.sub
                                              local.tee 1
                                              local.get 0
                                              i32.load
                                              local.get 1
                                              i32.load
                                              i32.sub
                                              i32.store
                                              local.get 3
                                              i32.const 1
                                              i32.add
                                              local.set 3
                                              local.get 1
                                              local.set 0
                                              br 19 (;@2;)
                                            end
                                            local.get 0
                                            i32.const 16
                                            i32.sub
                                            local.tee 1
                                            local.get 1
                                            i32.load
                                            local.get 0
                                            i32.load
                                            i32.or
                                            i32.store
                                            local.get 3
                                            i32.const 1
                                            i32.add
                                            local.set 3
                                            local.get 1
                                            local.set 0
                                            br 18 (;@2;)
                                          end
                                          local.get 0
                                          i32.const 16
                                          i32.sub
                                          local.tee 1
                                          local.get 0
                                          i32.load
                                          local.get 1
                                          i32.load
                                          i32.and
                                          i32.store
                                          local.get 3
                                          i32.const 1
                                          i32.add
                                          local.set 3
                                          local.get 1
                                          local.set 0
                                          br 17 (;@2;)
                                        end
                                        local.get 0
                                        i32.const 16
                                        i32.sub
                                        local.tee 1
                                        local.get 0
                                        i32.load
                                        local.get 1
                                        i32.load
                                        i32.div_s
                                        i32.store
                                        local.get 3
                                        i32.const 1
                                        i32.add
                                        local.set 3
                                        local.get 1
                                        local.set 0
                                        br 16 (;@2;)
                                      end
                                      local.get 0
                                      i32.const 16
                                      i32.sub
                                      local.tee 1
                                      local.get 1
                                      i32.load
                                      local.get 0
                                      i32.load
                                      i32.and
                                      i32.store
                                      local.get 3
                                      i32.const 1
                                      i32.add
                                      local.set 3
                                      local.get 1
                                      local.set 0
                                      br 15 (;@2;)
                                    end
                                    local.get 0
                                    i32.const 16
                                    i32.sub
                                    local.tee 1
                                    local.get 1
                                    i32.load
                                    local.get 0
                                    i32.load
                                    i32.mul
                                    i32.store
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.set 3
                                    local.get 1
                                    local.set 0
                                    br 14 (;@2;)
                                  end
                                  local.get 0
                                  i32.const 16
                                  i32.sub
                                  local.tee 1
                                  local.get 1
                                  i32.load
                                  local.get 0
                                  i32.load
                                  i32.or
                                  i32.store
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  local.set 3
                                  local.get 1
                                  local.set 0
                                  br 13 (;@2;)
                                end
                                local.get 0
                                i32.const 16
                                i32.sub
                                local.tee 1
                                local.get 1
                                i32.load
                                local.get 0
                                i32.load
                                i32.mul
                                i32.store
                                local.get 3
                                i32.const 1
                                i32.add
                                local.set 3
                                local.get 1
                                local.set 0
                                br 12 (;@2;)
                              end
                              local.get 0
                              local.get 0
                              i32.load
                              i32.load
                              i32.store
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                              br 11 (;@2;)
                            end
                            local.get 0
                            i32.const 16
                            i32.sub
                            local.tee 1
                            local.get 0
                            i32.load
                            local.get 1
                            i32.load
                            i32.shr_u
                            i32.store
                            local.get 3
                            i32.const 1
                            i32.add
                            local.set 3
                            local.get 1
                            local.set 0
                            br 10 (;@2;)
                          end
                          local.get 0
                          local.get 4
                          local.get 3
                          i32.load offset=1
                          i32.add
                          i32.load align=1
                          i32.store offset=16
                          local.get 3
                          i32.const 5
                          i32.add
                          local.set 3
                          local.get 0
                          i32.const 16
                          i32.add
                          local.set 0
                          br 9 (;@2;)
                        end
                        local.get 3
                        i32.const 1
                        i32.add
                        local.set 3
                        br 8 (;@2;)
                      end
                      local.get 0
                      i32.load
                      local.set 3
                      local.get 4
                      i32.const 576
                      i32.add
                      global.set 0
                      local.get 3
                      br 8 (;@1;)
                    end
                    block (result i32)  ;; label = @9
                      local.get 0
                      i32.load
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=1
                        local.get 3
                        i32.const 1
                        i32.add
                        i32.add
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 5
                      i32.add
                    end
                    local.set 3
                    local.get 0
                    i32.const 16
                    i32.sub
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 0
                  local.get 3
                  i32.load offset=1
                  i32.store offset=16
                  local.get 3
                  i32.const 5
                  i32.add
                  local.set 3
                  local.get 0
                  i32.const 16
                  i32.add
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 0
                i32.const 16
                i32.sub
                local.tee 1
                local.get 1
                i32.load
                local.get 0
                i32.load
                i32.add
                i32.store
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 1
                local.set 0
                br 4 (;@2;)
              end
              local.get 0
              local.get 3
              i32.load offset=1
              i32.store offset=16
              local.get 3
              i32.const 5
              i32.add
              local.set 3
              local.get 0
              i32.const 16
              i32.add
              local.set 0
              br 3 (;@2;)
            end
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            br 2 (;@2;)
          end
          local.get 0
          local.get 4
          local.get 3
          i32.load offset=1
          i32.add
          i32.load align=1
          i32.store offset=16
          local.get 3
          i32.const 5
          i32.add
          local.set 3
          local.get 0
          i32.const 16
          i32.add
          local.set 0
          br 1 (;@2;)
        end
        local.get 0
        i32.const 16
        i32.sub
        local.tee 1
        local.get 0
        i32.load
        local.get 1
        i32.load
        i32.shr_s
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        local.set 0
        br 0 (;@2;)
      end
      unreachable
    end
    i32.store offset=12
    local.get 5
    local.get 7
    i32.store offset=8
    local.get 5
    local.get 8
    i32.store offset=4
    local.get 5
    local.get 2
    i32.store
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 5
    i32.store offset=12
    i32.const 0
    local.set 3
    global.get 0
    i32.const 208
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 5
    i32.store offset=204
    local.get 2
    i32.const 160
    i32.add
    i32.const 0
    i32.const 40
    memory.fill
    local.get 2
    local.get 2
    i32.load offset=204
    i32.store offset=200
    i32.const 0
    local.get 2
    i32.const 200
    i32.add
    local.get 2
    i32.const 80
    i32.add
    local.get 2
    i32.const 160
    i32.add
    call 13
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      i32.const 3840
      i32.const 3840
      i32.load
      local.tee 1
      i32.const -33
      i32.and
      i32.store
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            i32.const 3888
            i32.load
            i32.eqz
            if  ;; label = @5
              i32.const 3888
              i32.const 80
              i32.store
              i32.const 3868
              i32.const 0
              i32.store
              i32.const 3856
              i64.const 0
              i64.store
              i32.const 3884
              i32.load
              local.set 3
              i32.const 3884
              local.get 2
              i32.store
              br 1 (;@4;)
            end
            i32.const 3856
            i32.load
            br_if 1 (;@3;)
          end
          i32.const 3840
          call 12
          br_if 1 (;@2;)
        end
        i32.const 3840
        local.get 2
        i32.const 200
        i32.add
        local.get 2
        i32.const 80
        i32.add
        local.get 2
        i32.const 160
        i32.add
        call 13
        drop
      end
      local.get 1
      i32.const 32
      i32.and
      local.set 1
      local.get 3
      if  ;; label = @2
        i32.const 3840
        i32.const 0
        i32.const 0
        i32.const 3876
        i32.load
        call_indirect (type 1)
        drop
        i32.const 3888
        i32.const 0
        i32.store
        i32.const 3884
        local.get 3
        i32.store
        i32.const 3868
        i32.const 0
        i32.store
        i32.const 3860
        i32.load
        drop
        i32.const 3856
        i64.const 0
        i64.store
      end
      i32.const 3840
      i32.const 3840
      i32.load
      local.get 1
      i32.or
      i32.store
    end
    local.get 2
    i32.const 208
    i32.add
    global.set 0
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    i32.const 0)
  (func (;7;) (type 0) (param i32) (result i32)
    (local i32 i32 i32)
    loop  ;; label = @1
      local.get 0
      local.tee 2
      i32.const 1
      i32.add
      local.set 0
      local.get 2
      i32.load8_s
      local.tee 1
      i32.const 32
      i32.eq
      local.get 1
      i32.const 9
      i32.sub
      i32.const 5
      i32.lt_u
      i32.or
      br_if 0 (;@1;)
    end
    i32.const 1
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 255
          i32.and
          i32.const 43
          i32.sub
          br_table 1 (;@2;) 2 (;@1;) 0 (;@3;) 2 (;@1;)
        end
        i32.const 0
        local.set 3
      end
      local.get 0
      i32.load8_s
      local.set 1
      local.get 0
      local.set 2
    end
    i32.const 0
    local.set 0
    local.get 1
    i32.const 48
    i32.sub
    local.tee 1
    i32.const 9
    i32.le_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.const 10
        i32.mul
        local.get 1
        i32.sub
        local.set 0
        local.get 2
        i32.load8_s offset=1
        local.set 1
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 1
        i32.const 48
        i32.sub
        local.tee 1
        i32.const 10
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    i32.const 0
    local.get 0
    i32.sub
    local.get 0
    local.get 3
    select)
  (func (;8;) (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 0
    i32.load offset=28
    local.tee 3
    i32.store offset=16
    local.get 0
    i32.load offset=20
    local.set 4
    local.get 5
    local.get 2
    i32.store offset=28
    local.get 5
    local.get 1
    i32.store offset=24
    local.get 5
    local.get 4
    local.get 3
    i32.sub
    local.tee 1
    i32.store offset=20
    local.get 1
    local.get 2
    i32.add
    local.set 6
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=60
            local.get 5
            i32.const 16
            i32.add
            i32.const 8
            i32.or
            local.get 5
            i32.const 16
            i32.add
            local.get 3
            local.get 4
            i32.eq
            local.tee 3
            select
            local.tee 4
            i32.const 1
            i32.const 2
            local.get 3
            select
            local.tee 7
            local.get 5
            i32.const 12
            i32.add
            call 0
            call 18
            if  ;; label = @5
              local.get 4
              local.set 1
              br 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 6
              local.get 5
              i32.load offset=12
              local.tee 3
              i32.eq
              br_if 2 (;@3;)
              local.get 3
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 4
                local.set 1
                br 4 (;@2;)
              end
              local.get 4
              i32.const 8
              i32.const 0
              local.get 3
              local.get 4
              i32.load offset=4
              local.tee 8
              i32.gt_u
              local.tee 9
              select
              i32.add
              local.tee 1
              local.get 3
              local.get 8
              i32.const 0
              local.get 9
              select
              i32.sub
              local.tee 8
              local.get 1
              i32.load
              i32.add
              i32.store
              local.get 4
              i32.const 12
              i32.const 4
              local.get 9
              select
              i32.add
              local.tee 4
              local.get 4
              i32.load
              local.get 8
              i32.sub
              i32.store
              local.get 6
              local.get 3
              i32.sub
              local.set 6
              local.get 0
              i32.load offset=60
              local.get 1
              local.tee 4
              local.get 7
              local.get 9
              i32.sub
              local.tee 7
              local.get 5
              i32.const 12
              i32.add
              call 0
              call 18
              i32.eqz
              br_if 0 (;@5;)
            end
          end
          local.get 6
          i32.const -1
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=44
        local.tee 3
        i32.store offset=28
        local.get 0
        local.get 3
        i32.store offset=20
        local.get 0
        local.get 3
        local.get 0
        i32.load offset=48
        i32.add
        i32.store offset=16
        local.get 2
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      i64.const 0
      i64.store offset=16
      local.get 0
      local.get 0
      i32.load
      i32.const 32
      i32.or
      i32.store
      i32.const 0
      local.get 7
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 2
      local.get 1
      i32.load offset=4
      i32.sub
    end
    local.set 3
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  (func (;9;) (type 0) (param i32) (result i32)
    i32.const 0)
  (func (;10;) (type 4) (param i32 i64 i32) (result i64)
    i64.const 0)
  (func (;11;) (type 3)
    call 1
    unreachable)
  (func (;12;) (type 0) (param i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load offset=72
    local.tee 1
    i32.const 1
    i32.sub
    local.get 1
    i32.or
    i32.store offset=72
    local.get 0
    i32.load
    local.tee 1
    i32.const 8
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 32
      i32.or
      i32.store
      i32.const -1
      return
    end
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    local.get 0
    i32.load offset=44
    local.tee 1
    i32.store offset=28
    local.get 0
    local.get 1
    i32.store offset=20
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=48
    i32.add
    i32.store offset=16
    i32.const 0)
  (func (;13;) (type 5) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    local.get 7
    i32.const 1055
    i32.store offset=60
    local.get 7
    i32.const 41
    i32.add
    local.set 21
    local.get 7
    i32.const 39
    i32.add
    local.set 22
    local.get 7
    i32.const 40
    i32.add
    local.set 18
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 4
                local.get 11
                i32.const 2147483647
                i32.xor
                i32.gt_s
                br_if 2 (;@4;)
                local.get 4
                local.get 11
                i32.add
                local.set 11
                local.get 7
                i32.load offset=60
                local.tee 10
                local.set 4
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 10
                        i32.load8_u
                        local.tee 9
                        if  ;; label = @11
                          loop  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 9
                                i32.const 255
                                i32.and
                                local.tee 9
                                i32.eqz
                                if  ;; label = @15
                                  local.get 4
                                  local.set 5
                                  br 1 (;@14;)
                                end
                                local.get 9
                                i32.const 37
                                i32.ne
                                br_if 1 (;@13;)
                                local.get 4
                                local.set 9
                                loop  ;; label = @15
                                  local.get 9
                                  i32.load8_u offset=1
                                  i32.const 37
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 9
                                    local.set 5
                                    br 2 (;@14;)
                                  end
                                  local.get 4
                                  i32.const 1
                                  i32.add
                                  local.set 4
                                  local.get 9
                                  i32.load8_u offset=2
                                  local.set 6
                                  local.get 9
                                  i32.const 2
                                  i32.add
                                  local.tee 5
                                  local.set 9
                                  local.get 6
                                  i32.const 37
                                  i32.eq
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 7
                              local.get 5
                              i32.store offset=60
                              local.get 4
                              local.get 10
                              i32.sub
                              local.tee 4
                              local.get 11
                              i32.const 2147483647
                              i32.xor
                              local.tee 9
                              i32.gt_s
                              br_if 9 (;@4;)
                              local.get 0
                              if  ;; label = @14
                                local.get 0
                                local.get 10
                                local.get 4
                                call 14
                              end
                              local.get 4
                              br_if 7 (;@6;)
                              local.get 5
                              i32.const 1
                              i32.add
                              local.set 4
                              i32.const -1
                              local.set 17
                              block  ;; label = @14
                                local.get 5
                                i32.load8_s offset=1
                                i32.const 48
                                i32.sub
                                local.tee 6
                                i32.const 9
                                i32.gt_u
                                br_if 0 (;@14;)
                                local.get 5
                                i32.load8_u offset=2
                                i32.const 36
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 5
                                i32.const 3
                                i32.add
                                local.set 4
                                i32.const 1
                                local.set 19
                                local.get 6
                                local.set 17
                              end
                              local.get 7
                              local.get 4
                              i32.store offset=60
                              i32.const 0
                              local.set 12
                              block  ;; label = @14
                                local.get 4
                                i32.load8_s
                                local.tee 14
                                i32.const 32
                                i32.sub
                                local.tee 5
                                i32.const 31
                                i32.gt_u
                                if  ;; label = @15
                                  local.get 4
                                  local.set 6
                                  br 1 (;@14;)
                                end
                                local.get 4
                                local.set 6
                                i32.const 1
                                local.get 5
                                i32.shl
                                local.tee 5
                                i32.const 75913
                                i32.and
                                i32.eqz
                                br_if 0 (;@14;)
                                loop  ;; label = @15
                                  local.get 7
                                  local.get 4
                                  i32.const 1
                                  i32.add
                                  local.tee 6
                                  i32.store offset=60
                                  local.get 5
                                  local.get 12
                                  i32.or
                                  local.set 12
                                  local.get 4
                                  i32.load8_s offset=1
                                  local.tee 14
                                  i32.const 32
                                  i32.sub
                                  local.tee 5
                                  i32.const 32
                                  i32.ge_u
                                  br_if 1 (;@14;)
                                  local.get 6
                                  local.set 4
                                  i32.const 1
                                  local.get 5
                                  i32.shl
                                  local.tee 5
                                  i32.const 75913
                                  i32.and
                                  br_if 0 (;@15;)
                                end
                              end
                              block  ;; label = @14
                                local.get 14
                                i32.const 42
                                i32.eq
                                if  ;; label = @15
                                  block (result i32)  ;; label = @16
                                    block  ;; label = @17
                                      local.get 6
                                      i32.load8_s offset=1
                                      i32.const 48
                                      i32.sub
                                      local.tee 4
                                      i32.const 9
                                      i32.gt_u
                                      br_if 0 (;@17;)
                                      local.get 6
                                      i32.load8_u offset=2
                                      i32.const 36
                                      i32.ne
                                      br_if 0 (;@17;)
                                      block (result i32)  ;; label = @18
                                        local.get 0
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 4
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.const 10
                                          i32.store
                                          i32.const 0
                                          br 1 (;@18;)
                                        end
                                        local.get 2
                                        local.get 4
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        i32.load
                                      end
                                      local.set 13
                                      local.get 6
                                      i32.const 3
                                      i32.add
                                      local.set 4
                                      i32.const 1
                                      br 1 (;@16;)
                                    end
                                    local.get 19
                                    br_if 6 (;@10;)
                                    local.get 6
                                    i32.const 1
                                    i32.add
                                    local.set 4
                                    local.get 0
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 7
                                      local.get 4
                                      i32.store offset=60
                                      i32.const 0
                                      local.set 19
                                      i32.const 0
                                      local.set 13
                                      br 3 (;@14;)
                                    end
                                    local.get 1
                                    local.get 1
                                    i32.load
                                    local.tee 6
                                    i32.const 4
                                    i32.add
                                    i32.store
                                    local.get 6
                                    i32.load
                                    local.set 13
                                    i32.const 0
                                  end
                                  local.set 19
                                  local.get 7
                                  local.get 4
                                  i32.store offset=60
                                  local.get 13
                                  i32.const 0
                                  i32.ge_s
                                  br_if 1 (;@14;)
                                  i32.const 0
                                  local.get 13
                                  i32.sub
                                  local.set 13
                                  local.get 12
                                  i32.const 8192
                                  i32.or
                                  local.set 12
                                  br 1 (;@14;)
                                end
                                local.get 7
                                i32.const 60
                                i32.add
                                call 15
                                local.tee 13
                                i32.const 0
                                i32.lt_s
                                br_if 10 (;@4;)
                                local.get 7
                                i32.load offset=60
                                local.set 4
                              end
                              i32.const 0
                              local.set 6
                              i32.const -1
                              local.set 8
                              block (result i32)  ;; label = @14
                                i32.const 0
                                local.get 4
                                i32.load8_u
                                i32.const 46
                                i32.ne
                                br_if 0 (;@14;)
                                drop
                                local.get 4
                                i32.load8_u offset=1
                                i32.const 42
                                i32.eq
                                if  ;; label = @15
                                  block (result i32)  ;; label = @16
                                    block  ;; label = @17
                                      local.get 4
                                      i32.load8_s offset=2
                                      i32.const 48
                                      i32.sub
                                      local.tee 5
                                      i32.const 9
                                      i32.gt_u
                                      br_if 0 (;@17;)
                                      local.get 4
                                      i32.load8_u offset=3
                                      i32.const 36
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 4
                                      i32.const 4
                                      i32.add
                                      local.set 4
                                      block (result i32)  ;; label = @18
                                        local.get 0
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 5
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.const 10
                                          i32.store
                                          i32.const 0
                                          br 1 (;@18;)
                                        end
                                        local.get 2
                                        local.get 5
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        i32.load
                                      end
                                      br 1 (;@16;)
                                    end
                                    local.get 19
                                    br_if 6 (;@10;)
                                    local.get 4
                                    i32.const 2
                                    i32.add
                                    local.set 4
                                    i32.const 0
                                    local.get 0
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    drop
                                    local.get 1
                                    local.get 1
                                    i32.load
                                    local.tee 5
                                    i32.const 4
                                    i32.add
                                    i32.store
                                    local.get 5
                                    i32.load
                                  end
                                  local.set 8
                                  local.get 7
                                  local.get 4
                                  i32.store offset=60
                                  local.get 8
                                  i32.const 0
                                  i32.ge_s
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 4
                                i32.const 1
                                i32.add
                                i32.store offset=60
                                local.get 7
                                i32.const 60
                                i32.add
                                call 15
                                local.set 8
                                local.get 7
                                i32.load offset=60
                                local.set 4
                                i32.const 1
                              end
                              local.set 20
                              loop  ;; label = @14
                                local.get 6
                                local.set 5
                                i32.const 28
                                local.set 16
                                local.get 4
                                local.tee 14
                                i32.load8_s
                                local.tee 6
                                i32.const 123
                                i32.sub
                                i32.const -58
                                i32.lt_u
                                br_if 11 (;@3;)
                                local.get 4
                                i32.const 1
                                i32.add
                                local.set 4
                                local.get 5
                                i32.const 58
                                i32.mul
                                local.get 6
                                i32.add
                                i32.const 1039
                                i32.add
                                i32.load8_u
                                local.tee 6
                                i32.const 1
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 8
                                i32.lt_u
                                br_if 0 (;@14;)
                              end
                              local.get 7
                              local.get 4
                              i32.store offset=60
                              block  ;; label = @14
                                local.get 6
                                i32.const 27
                                i32.ne
                                if  ;; label = @15
                                  local.get 6
                                  i32.eqz
                                  br_if 12 (;@3;)
                                  local.get 17
                                  i32.const 0
                                  i32.ge_s
                                  if  ;; label = @16
                                    local.get 0
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 17
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.get 6
                                      i32.store
                                      br 12 (;@5;)
                                    end
                                    local.get 7
                                    local.get 2
                                    local.get 17
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    i64.load
                                    i64.store offset=48
                                    br 2 (;@14;)
                                  end
                                  local.get 0
                                  i32.eqz
                                  br_if 8 (;@7;)
                                  local.get 7
                                  i32.const 48
                                  i32.add
                                  local.get 6
                                  local.get 1
                                  call 16
                                  br 1 (;@14;)
                                end
                                local.get 17
                                i32.const 0
                                i32.ge_s
                                br_if 11 (;@3;)
                                i32.const 0
                                local.set 4
                                local.get 0
                                i32.eqz
                                br_if 8 (;@6;)
                              end
                              local.get 0
                              i32.load8_u
                              i32.const 32
                              i32.and
                              br_if 11 (;@2;)
                              local.get 12
                              i32.const -65537
                              i32.and
                              local.tee 15
                              local.get 12
                              local.get 12
                              i32.const 8192
                              i32.and
                              select
                              local.set 6
                              i32.const 0
                              local.set 12
                              i32.const 1024
                              local.set 17
                              local.get 18
                              local.set 16
                              block  ;; label = @14
                                block  ;; label = @15
                                  block (result i32)  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block (result i32)  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                local.get 14
                                                                i32.load8_u
                                                                local.tee 14
                                                                i32.extend8_s
                                                                local.tee 4
                                                                i32.const -45
                                                                i32.and
                                                                local.get 4
                                                                local.get 14
                                                                i32.const 15
                                                                i32.and
                                                                i32.const 3
                                                                i32.eq
                                                                select
                                                                local.get 4
                                                                local.get 5
                                                                select
                                                                local.tee 4
                                                                i32.const 88
                                                                i32.sub
                                                                br_table 4 (;@26;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 16 (;@14;) 22 (;@8;) 9 (;@21;) 6 (;@24;) 16 (;@14;) 16 (;@14;) 16 (;@14;) 22 (;@8;) 6 (;@24;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 2 (;@28;) 5 (;@25;) 3 (;@27;) 22 (;@8;) 22 (;@8;) 10 (;@20;) 22 (;@8;) 1 (;@29;) 22 (;@8;) 22 (;@8;) 4 (;@26;) 0 (;@30;)
                                                              end
                                                              block  ;; label = @30
                                                                local.get 4
                                                                i32.const 65
                                                                i32.sub
                                                                br_table 16 (;@14;) 22 (;@8;) 11 (;@19;) 22 (;@8;) 16 (;@14;) 16 (;@14;) 16 (;@14;) 0 (;@30;)
                                                              end
                                                              local.get 4
                                                              i32.const 83
                                                              i32.eq
                                                              br_if 11 (;@18;)
                                                              br 21 (;@8;)
                                                            end
                                                            local.get 7
                                                            i64.load offset=48
                                                            local.set 24
                                                            i32.const 1024
                                                            br 5 (;@23;)
                                                          end
                                                          i32.const 0
                                                          local.set 4
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        local.get 5
                                                                        br_table 0 (;@34;) 1 (;@33;) 2 (;@32;) 3 (;@31;) 4 (;@30;) 28 (;@6;) 5 (;@29;) 6 (;@28;) 28 (;@6;)
                                                                      end
                                                                      local.get 7
                                                                      i32.load offset=48
                                                                      local.get 11
                                                                      i32.store
                                                                      br 27 (;@6;)
                                                                    end
                                                                    local.get 7
                                                                    i32.load offset=48
                                                                    local.get 11
                                                                    i32.store
                                                                    br 26 (;@6;)
                                                                  end
                                                                  local.get 7
                                                                  i32.load offset=48
                                                                  local.get 11
                                                                  i64.extend_i32_s
                                                                  i64.store
                                                                  br 25 (;@6;)
                                                                end
                                                                local.get 7
                                                                i32.load offset=48
                                                                local.get 11
                                                                i32.store16
                                                                br 24 (;@6;)
                                                              end
                                                              local.get 7
                                                              i32.load offset=48
                                                              local.get 11
                                                              i32.store8
                                                              br 23 (;@6;)
                                                            end
                                                            local.get 7
                                                            i32.load offset=48
                                                            local.get 11
                                                            i32.store
                                                            br 22 (;@6;)
                                                          end
                                                          local.get 7
                                                          i32.load offset=48
                                                          local.get 11
                                                          i64.extend_i32_s
                                                          i64.store
                                                          br 21 (;@6;)
                                                        end
                                                        i32.const 8
                                                        local.get 8
                                                        local.get 8
                                                        i32.const 8
                                                        i32.le_u
                                                        select
                                                        local.set 8
                                                        local.get 6
                                                        i32.const 8
                                                        i32.or
                                                        local.set 6
                                                        i32.const 120
                                                        local.set 4
                                                      end
                                                      local.get 18
                                                      local.set 15
                                                      local.get 4
                                                      i32.const 32
                                                      i32.and
                                                      local.set 5
                                                      local.get 7
                                                      i64.load offset=48
                                                      local.tee 24
                                                      local.tee 23
                                                      i64.const 0
                                                      i64.ne
                                                      if  ;; label = @26
                                                        loop  ;; label = @27
                                                          local.get 15
                                                          i32.const 1
                                                          i32.sub
                                                          local.tee 15
                                                          local.get 23
                                                          i32.wrap_i64
                                                          i32.const 15
                                                          i32.and
                                                          i32.load8_u offset=1568
                                                          local.get 5
                                                          i32.or
                                                          i32.store8
                                                          local.get 23
                                                          i64.const 4
                                                          i64.shr_u
                                                          local.tee 23
                                                          i64.const 0
                                                          i64.ne
                                                          br_if 0 (;@27;)
                                                        end
                                                      end
                                                      local.get 15
                                                      local.set 10
                                                      local.get 24
                                                      i64.eqz
                                                      br_if 3 (;@22;)
                                                      local.get 6
                                                      i32.const 8
                                                      i32.and
                                                      i32.eqz
                                                      br_if 3 (;@22;)
                                                      local.get 4
                                                      i32.const 4
                                                      i32.shr_u
                                                      i32.const 1024
                                                      i32.add
                                                      local.set 17
                                                      i32.const 2
                                                      local.set 12
                                                      br 3 (;@22;)
                                                    end
                                                    local.get 18
                                                    local.set 4
                                                    local.get 7
                                                    i64.load offset=48
                                                    local.tee 24
                                                    local.tee 23
                                                    i64.const 0
                                                    i64.ne
                                                    if  ;; label = @25
                                                      loop  ;; label = @26
                                                        local.get 4
                                                        i32.const 1
                                                        i32.sub
                                                        local.tee 4
                                                        local.get 23
                                                        i32.wrap_i64
                                                        i32.const 7
                                                        i32.and
                                                        i32.const 48
                                                        i32.or
                                                        i32.store8
                                                        local.get 23
                                                        i64.const 3
                                                        i64.shr_u
                                                        local.tee 23
                                                        i64.const 0
                                                        i64.ne
                                                        br_if 0 (;@26;)
                                                      end
                                                    end
                                                    local.get 4
                                                    local.set 10
                                                    local.get 6
                                                    i32.const 8
                                                    i32.and
                                                    i32.eqz
                                                    br_if 2 (;@22;)
                                                    local.get 8
                                                    local.get 21
                                                    local.get 4
                                                    i32.sub
                                                    local.tee 4
                                                    local.get 4
                                                    local.get 8
                                                    i32.lt_s
                                                    select
                                                    local.set 8
                                                    br 2 (;@22;)
                                                  end
                                                  local.get 7
                                                  i64.load offset=48
                                                  local.tee 24
                                                  i64.const 0
                                                  i64.lt_s
                                                  if  ;; label = @24
                                                    local.get 7
                                                    i64.const 0
                                                    local.get 24
                                                    i64.sub
                                                    local.tee 24
                                                    i64.store offset=48
                                                    i32.const 1
                                                    local.set 12
                                                    i32.const 1024
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 6
                                                  i32.const 2048
                                                  i32.and
                                                  if  ;; label = @24
                                                    i32.const 1
                                                    local.set 12
                                                    i32.const 1025
                                                    br 1 (;@23;)
                                                  end
                                                  i32.const 1026
                                                  i32.const 1024
                                                  local.get 6
                                                  i32.const 1
                                                  i32.and
                                                  local.tee 12
                                                  select
                                                end
                                                local.set 17
                                                local.get 18
                                                local.set 5
                                                local.get 24
                                                local.tee 23
                                                i64.const 4294967296
                                                i64.ge_u
                                                if  ;; label = @23
                                                  loop  ;; label = @24
                                                    local.get 5
                                                    i32.const 1
                                                    i32.sub
                                                    local.tee 5
                                                    local.get 23
                                                    local.tee 25
                                                    local.get 23
                                                    i64.const 10
                                                    i64.div_u
                                                    local.tee 23
                                                    i64.const 10
                                                    i64.mul
                                                    i64.sub
                                                    i32.wrap_i64
                                                    i32.const 48
                                                    i32.or
                                                    i32.store8
                                                    local.get 25
                                                    i64.const 42949672959
                                                    i64.gt_u
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 23
                                                i32.wrap_i64
                                                local.set 15
                                                local.get 23
                                                i64.const 10
                                                i64.ge_u
                                                if  ;; label = @23
                                                  loop  ;; label = @24
                                                    local.get 5
                                                    i32.const 1
                                                    i32.sub
                                                    local.tee 5
                                                    local.get 15
                                                    local.tee 4
                                                    local.get 4
                                                    i32.const 10
                                                    i32.div_u
                                                    local.tee 15
                                                    i32.const 10
                                                    i32.mul
                                                    i32.sub
                                                    i32.const 48
                                                    i32.or
                                                    i32.store8
                                                    local.get 4
                                                    i32.const 99
                                                    i32.gt_u
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 15
                                                if  ;; label = @23
                                                  local.get 5
                                                  i32.const 1
                                                  i32.sub
                                                  local.tee 5
                                                  local.get 15
                                                  i32.const 48
                                                  i32.or
                                                  i32.store8
                                                end
                                                local.get 5
                                                local.set 10
                                              end
                                              local.get 20
                                              local.get 8
                                              i32.const 0
                                              i32.lt_s
                                              i32.and
                                              br_if 17 (;@4;)
                                              local.get 6
                                              i32.const -65537
                                              i32.and
                                              local.get 6
                                              local.get 20
                                              select
                                              local.set 6
                                              block  ;; label = @22
                                                local.get 24
                                                i64.const 0
                                                i64.ne
                                                br_if 0 (;@22;)
                                                local.get 8
                                                br_if 0 (;@22;)
                                                local.get 18
                                                local.set 10
                                                i32.const 0
                                                local.set 8
                                                br 14 (;@8;)
                                              end
                                              local.get 8
                                              local.get 24
                                              i64.eqz
                                              local.get 18
                                              local.get 10
                                              i32.sub
                                              i32.add
                                              local.tee 4
                                              local.get 4
                                              local.get 8
                                              i32.lt_s
                                              select
                                              local.set 8
                                              br 13 (;@8;)
                                            end
                                            local.get 7
                                            i32.load8_u offset=48
                                            local.set 4
                                            br 11 (;@9;)
                                          end
                                          block (result i32)  ;; label = @20
                                            i32.const 2147483647
                                            local.get 8
                                            local.get 8
                                            i32.const 2147483647
                                            i32.ge_u
                                            select
                                            local.tee 14
                                            local.tee 6
                                            i32.const 0
                                            i32.ne
                                            local.set 5
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 7
                                                  i32.load offset=48
                                                  local.tee 4
                                                  i32.const 1048
                                                  local.get 4
                                                  select
                                                  local.tee 10
                                                  local.tee 4
                                                  i32.const 3
                                                  i32.and
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 6
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  loop  ;; label = @24
                                                    local.get 4
                                                    i32.load8_u
                                                    i32.eqz
                                                    br_if 2 (;@22;)
                                                    local.get 6
                                                    i32.const 1
                                                    i32.sub
                                                    local.tee 6
                                                    i32.const 0
                                                    i32.ne
                                                    local.set 5
                                                    local.get 4
                                                    i32.const 1
                                                    i32.add
                                                    local.tee 4
                                                    i32.const 3
                                                    i32.and
                                                    i32.eqz
                                                    br_if 1 (;@23;)
                                                    local.get 6
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 5
                                                i32.eqz
                                                br_if 1 (;@21;)
                                                block  ;; label = @23
                                                  local.get 4
                                                  i32.load8_u
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 6
                                                  i32.const 4
                                                  i32.lt_u
                                                  br_if 0 (;@23;)
                                                  loop  ;; label = @24
                                                    i32.const 16843008
                                                    local.get 4
                                                    i32.load
                                                    local.tee 5
                                                    i32.sub
                                                    local.get 5
                                                    i32.or
                                                    i32.const -2139062144
                                                    i32.and
                                                    i32.const -2139062144
                                                    i32.ne
                                                    br_if 2 (;@22;)
                                                    local.get 4
                                                    i32.const 4
                                                    i32.add
                                                    local.set 4
                                                    local.get 6
                                                    i32.const 4
                                                    i32.sub
                                                    local.tee 6
                                                    i32.const 3
                                                    i32.gt_u
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 6
                                                i32.eqz
                                                br_if 1 (;@21;)
                                              end
                                              loop  ;; label = @22
                                                local.get 4
                                                local.get 4
                                                i32.load8_u
                                                i32.eqz
                                                br_if 2 (;@20;)
                                                drop
                                                local.get 4
                                                i32.const 1
                                                i32.add
                                                local.set 4
                                                local.get 6
                                                i32.const 1
                                                i32.sub
                                                local.tee 6
                                                br_if 0 (;@22;)
                                              end
                                            end
                                            i32.const 0
                                          end
                                          local.tee 4
                                          local.get 10
                                          i32.sub
                                          local.get 14
                                          local.get 4
                                          select
                                          local.tee 4
                                          local.get 10
                                          i32.add
                                          local.set 16
                                          local.get 8
                                          i32.const 0
                                          i32.ge_s
                                          if  ;; label = @20
                                            local.get 15
                                            local.set 6
                                            local.get 4
                                            local.set 8
                                            br 12 (;@8;)
                                          end
                                          local.get 15
                                          local.set 6
                                          local.get 4
                                          local.set 8
                                          local.get 16
                                          i32.load8_u
                                          br_if 15 (;@4;)
                                          br 11 (;@8;)
                                        end
                                        local.get 7
                                        i64.load offset=48
                                        local.tee 24
                                        i64.const 0
                                        i64.ne
                                        br_if 1 (;@17;)
                                        i32.const 0
                                        local.set 4
                                        br 9 (;@9;)
                                      end
                                      local.get 8
                                      if  ;; label = @18
                                        local.get 7
                                        i32.load offset=48
                                        br 2 (;@16;)
                                      end
                                      i32.const 0
                                      local.set 4
                                      local.get 0
                                      i32.const 32
                                      local.get 13
                                      i32.const 0
                                      local.get 6
                                      call 17
                                      br 2 (;@15;)
                                    end
                                    local.get 7
                                    i32.const 0
                                    i32.store offset=12
                                    local.get 7
                                    local.get 24
                                    i64.store32 offset=8
                                    local.get 7
                                    local.get 7
                                    i32.const 8
                                    i32.add
                                    i32.store offset=48
                                    i32.const -1
                                    local.set 8
                                    local.get 7
                                    i32.const 8
                                    i32.add
                                  end
                                  local.set 9
                                  i32.const 0
                                  local.set 4
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      local.get 9
                                      i32.load
                                      local.tee 5
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 7
                                      i32.const 4
                                      i32.add
                                      local.get 5
                                      call 19
                                      local.tee 5
                                      i32.const 0
                                      i32.lt_s
                                      br_if 15 (;@2;)
                                      local.get 5
                                      local.get 8
                                      local.get 4
                                      i32.sub
                                      i32.gt_u
                                      br_if 0 (;@17;)
                                      local.get 9
                                      i32.const 4
                                      i32.add
                                      local.set 9
                                      local.get 4
                                      local.get 5
                                      i32.add
                                      local.tee 4
                                      local.get 8
                                      i32.lt_u
                                      br_if 1 (;@16;)
                                    end
                                  end
                                  i32.const 61
                                  local.set 16
                                  local.get 4
                                  i32.const 0
                                  i32.lt_s
                                  br_if 12 (;@3;)
                                  local.get 0
                                  i32.const 32
                                  local.get 13
                                  local.get 4
                                  local.get 6
                                  call 17
                                  local.get 4
                                  i32.eqz
                                  if  ;; label = @16
                                    i32.const 0
                                    local.set 4
                                    br 1 (;@15;)
                                  end
                                  i32.const 0
                                  local.set 5
                                  local.get 7
                                  i32.load offset=48
                                  local.set 9
                                  loop  ;; label = @16
                                    local.get 9
                                    i32.load
                                    local.tee 10
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    local.get 7
                                    i32.const 4
                                    i32.add
                                    local.get 10
                                    call 19
                                    local.tee 10
                                    local.get 5
                                    i32.add
                                    local.tee 5
                                    local.get 4
                                    i32.gt_u
                                    br_if 1 (;@15;)
                                    local.get 0
                                    local.get 7
                                    i32.const 4
                                    i32.add
                                    local.get 10
                                    call 14
                                    local.get 9
                                    i32.const 4
                                    i32.add
                                    local.set 9
                                    local.get 4
                                    local.get 5
                                    i32.gt_u
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.const 32
                                local.get 13
                                local.get 4
                                local.get 6
                                i32.const 8192
                                i32.xor
                                call 17
                                local.get 13
                                local.get 4
                                local.get 4
                                local.get 13
                                i32.lt_s
                                select
                                local.set 4
                                br 8 (;@6;)
                              end
                              local.get 20
                              local.get 8
                              i32.const 0
                              i32.lt_s
                              i32.and
                              br_if 9 (;@4;)
                              i32.const 61
                              local.set 16
                              local.get 7
                              f64.load offset=48
                              unreachable
                            end
                            local.get 4
                            i32.load8_u offset=1
                            local.set 9
                            local.get 4
                            i32.const 1
                            i32.add
                            local.set 4
                            br 0 (;@12;)
                          end
                          unreachable
                        end
                        local.get 0
                        br_if 9 (;@1;)
                        local.get 19
                        i32.eqz
                        br_if 3 (;@7;)
                        i32.const 1
                        local.set 4
                        loop  ;; label = @11
                          local.get 3
                          local.get 4
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.tee 9
                          if  ;; label = @12
                            local.get 2
                            local.get 4
                            i32.const 3
                            i32.shl
                            i32.add
                            local.get 9
                            local.get 1
                            call 16
                            i32.const 1
                            local.set 11
                            local.get 4
                            i32.const 1
                            i32.add
                            local.tee 4
                            i32.const 10
                            i32.ne
                            br_if 1 (;@11;)
                            br 11 (;@1;)
                          end
                        end
                        local.get 4
                        i32.const 10
                        i32.ge_u
                        if  ;; label = @11
                          i32.const 1
                          local.set 11
                          br 10 (;@1;)
                        end
                        loop  ;; label = @11
                          local.get 3
                          local.get 4
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          br_if 1 (;@10;)
                          i32.const 1
                          local.set 11
                          local.get 4
                          i32.const 1
                          i32.add
                          local.tee 4
                          i32.const 10
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 9 (;@1;)
                      end
                      i32.const 28
                      local.set 16
                      br 6 (;@3;)
                    end
                    local.get 7
                    local.get 4
                    i32.store8 offset=39
                    i32.const 1
                    local.set 8
                    local.get 22
                    local.set 10
                    local.get 15
                    local.set 6
                  end
                  local.get 8
                  local.get 16
                  local.get 10
                  i32.sub
                  local.tee 14
                  local.get 8
                  local.get 14
                  i32.gt_s
                  select
                  local.tee 8
                  local.get 12
                  i32.const 2147483647
                  i32.xor
                  i32.gt_s
                  br_if 3 (;@4;)
                  i32.const 61
                  local.set 16
                  local.get 13
                  local.get 8
                  local.get 12
                  i32.add
                  local.tee 5
                  local.get 5
                  local.get 13
                  i32.lt_s
                  select
                  local.tee 4
                  local.get 9
                  i32.gt_u
                  br_if 4 (;@3;)
                  local.get 0
                  i32.const 32
                  local.get 4
                  local.get 5
                  local.get 6
                  call 17
                  local.get 0
                  local.get 17
                  local.get 12
                  call 14
                  local.get 0
                  i32.const 48
                  local.get 4
                  local.get 5
                  local.get 6
                  i32.const 65536
                  i32.xor
                  call 17
                  local.get 0
                  i32.const 48
                  local.get 8
                  local.get 14
                  i32.const 0
                  call 17
                  local.get 0
                  local.get 10
                  local.get 14
                  call 14
                  local.get 0
                  i32.const 32
                  local.get 4
                  local.get 5
                  local.get 6
                  i32.const 8192
                  i32.xor
                  call 17
                  br 1 (;@6;)
                end
              end
            end
            i32.const 0
            local.set 11
            br 3 (;@1;)
          end
          i32.const 61
          local.set 16
        end
        i32.const 7864
        local.get 16
        i32.store
      end
      i32.const -1
      local.set 11
    end
    local.get 7
    i32.const -64
    i32.sub
    global.set 0
    local.get 11)
  (func (;14;) (type 6) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load8_u
    i32.const 32
    i32.and
    i32.eqz
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
        else
          local.get 0
          call 12
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=16
        end
        local.get 0
        i32.load offset=20
        local.tee 4
        i32.sub
        local.get 2
        i32.lt_u
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 0
          i32.load offset=36
          call_indirect (type 1)
          drop
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=80
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.set 3
            loop  ;; label = @5
              local.get 1
              local.get 3
              i32.add
              local.tee 5
              i32.const 1
              i32.sub
              i32.load8_u
              i32.const 10
              i32.ne
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.sub
                local.tee 3
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 0
            local.get 1
            local.get 3
            local.get 0
            i32.load offset=36
            call_indirect (type 1)
            local.get 3
            i32.lt_u
            br_if 2 (;@2;)
            local.get 2
            local.get 3
            i32.sub
            local.set 2
            local.get 0
            i32.load offset=20
            local.set 4
            br 1 (;@3;)
          end
          local.get 1
          local.set 5
        end
        local.get 2
        if  ;; label = @3
          local.get 4
          local.get 5
          local.get 2
          memory.copy
        end
        local.get 0
        local.get 0
        i32.load offset=20
        local.get 2
        i32.add
        i32.store offset=20
      end
    end)
  (func (;15;) (type 0) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.load8_s
    i32.const 48
    i32.sub
    local.tee 2
    i32.const 9
    i32.gt_u
    if  ;; label = @1
      i32.const 0
      return
    end
    loop  ;; label = @1
      i32.const -1
      local.set 4
      local.get 1
      i32.const 214748364
      i32.le_u
      if  ;; label = @2
        i32.const -1
        local.get 2
        local.get 1
        i32.const 10
        i32.mul
        local.tee 1
        i32.add
        local.get 2
        local.get 1
        i32.const 2147483647
        i32.xor
        i32.gt_u
        select
        local.set 4
      end
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      local.tee 2
      i32.store
      local.get 3
      i32.load8_s offset=1
      local.set 5
      local.get 4
      local.set 1
      local.get 2
      local.set 3
      local.get 5
      i32.const 48
      i32.sub
      local.tee 2
      i32.const 10
      i32.lt_u
      br_if 0 (;@1;)
    end
    local.get 1)
  (func (;16;) (type 6) (param i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 1
                                          i32.const 9
                                          i32.sub
                                          br_table 0 (;@19;) 1 (;@18;) 2 (;@17;) 5 (;@14;) 3 (;@16;) 4 (;@15;) 6 (;@13;) 7 (;@12;) 8 (;@11;) 9 (;@10;) 10 (;@9;) 11 (;@8;) 12 (;@7;) 13 (;@6;) 14 (;@5;) 15 (;@4;) 16 (;@3;) 17 (;@2;) 18 (;@1;)
                                        end
                                        local.get 2
                                        local.get 2
                                        i32.load
                                        local.tee 1
                                        i32.const 4
                                        i32.add
                                        i32.store
                                        local.get 0
                                        local.get 1
                                        i32.load
                                        i32.store
                                        return
                                      end
                                      local.get 2
                                      local.get 2
                                      i32.load
                                      local.tee 1
                                      i32.const 4
                                      i32.add
                                      i32.store
                                      local.get 0
                                      local.get 1
                                      i64.load32_s
                                      i64.store
                                      return
                                    end
                                    local.get 2
                                    local.get 2
                                    i32.load
                                    local.tee 1
                                    i32.const 4
                                    i32.add
                                    i32.store
                                    local.get 0
                                    local.get 1
                                    i64.load32_u
                                    i64.store
                                    return
                                  end
                                  local.get 2
                                  local.get 2
                                  i32.load
                                  local.tee 1
                                  i32.const 4
                                  i32.add
                                  i32.store
                                  local.get 0
                                  local.get 1
                                  i64.load32_s
                                  i64.store
                                  return
                                end
                                local.get 2
                                local.get 2
                                i32.load
                                local.tee 1
                                i32.const 4
                                i32.add
                                i32.store
                                local.get 0
                                local.get 1
                                i64.load32_u
                                i64.store
                                return
                              end
                              local.get 2
                              local.get 2
                              i32.load
                              i32.const 7
                              i32.add
                              i32.const -8
                              i32.and
                              local.tee 1
                              i32.const 8
                              i32.add
                              i32.store
                              local.get 0
                              local.get 1
                              i64.load
                              i64.store
                              return
                            end
                            local.get 2
                            local.get 2
                            i32.load
                            local.tee 1
                            i32.const 4
                            i32.add
                            i32.store
                            local.get 0
                            local.get 1
                            i64.load16_s
                            i64.store
                            return
                          end
                          local.get 2
                          local.get 2
                          i32.load
                          local.tee 1
                          i32.const 4
                          i32.add
                          i32.store
                          local.get 0
                          local.get 1
                          i64.load16_u
                          i64.store
                          return
                        end
                        local.get 2
                        local.get 2
                        i32.load
                        local.tee 1
                        i32.const 4
                        i32.add
                        i32.store
                        local.get 0
                        local.get 1
                        i64.load8_s
                        i64.store
                        return
                      end
                      local.get 2
                      local.get 2
                      i32.load
                      local.tee 1
                      i32.const 4
                      i32.add
                      i32.store
                      local.get 0
                      local.get 1
                      i64.load8_u
                      i64.store
                      return
                    end
                    local.get 2
                    local.get 2
                    i32.load
                    i32.const 7
                    i32.add
                    i32.const -8
                    i32.and
                    local.tee 1
                    i32.const 8
                    i32.add
                    i32.store
                    local.get 0
                    local.get 1
                    i64.load
                    i64.store
                    return
                  end
                  local.get 2
                  local.get 2
                  i32.load
                  local.tee 1
                  i32.const 4
                  i32.add
                  i32.store
                  local.get 0
                  local.get 1
                  i64.load32_u
                  i64.store
                  return
                end
                local.get 2
                local.get 2
                i32.load
                i32.const 7
                i32.add
                i32.const -8
                i32.and
                local.tee 1
                i32.const 8
                i32.add
                i32.store
                local.get 0
                local.get 1
                i64.load
                i64.store
                return
              end
              local.get 2
              local.get 2
              i32.load
              i32.const 7
              i32.add
              i32.const -8
              i32.and
              local.tee 1
              i32.const 8
              i32.add
              i32.store
              local.get 0
              local.get 1
              i64.load
              i64.store
              return
            end
            local.get 2
            local.get 2
            i32.load
            local.tee 1
            i32.const 4
            i32.add
            i32.store
            local.get 0
            local.get 1
            i64.load32_s
            i64.store
            return
          end
          local.get 2
          local.get 2
          i32.load
          local.tee 1
          i32.const 4
          i32.add
          i32.store
          local.get 0
          local.get 1
          i64.load32_u
          i64.store
          return
        end
        local.get 2
        local.get 2
        i32.load
        i32.const 7
        i32.add
        i32.const -8
        i32.and
        local.tee 1
        i32.const 8
        i32.add
        i32.store
        local.get 0
        local.get 1
        f64.load
        f64.store
        return
      end
      unreachable
    end)
  (func (;17;) (type 8) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 73728
      i32.and
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.sub
      local.tee 3
      i32.const 256
      local.get 3
      i32.const 256
      i32.lt_u
      local.tee 2
      select
      local.tee 4
      if  ;; label = @2
        local.get 5
        local.get 1
        local.get 4
        memory.fill
      end
      local.get 2
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 5
          i32.const 256
          call 14
          local.get 3
          i32.const 256
          i32.sub
          local.tee 3
          i32.const 255
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 5
      local.get 3
      call 14
    end
    local.get 5
    i32.const 256
    i32.add
    global.set 0)
  (func (;18;) (type 0) (param i32) (result i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 7864
    local.get 0
    i32.store
    i32.const -1)
  (func (;19;) (type 9) (param i32 i32) (result i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        if (result i32)  ;; label = @3
          local.get 1
          i32.const 127
          i32.le_u
          br_if 1 (;@2;)
          block  ;; label = @4
            i32.const 3988
            i32.load
            i32.load
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const -128
              i32.and
              i32.const 57216
              i32.eq
              br_if 3 (;@2;)
              i32.const 7864
              i32.const 25
              i32.store
              br 1 (;@4;)
            end
            local.get 1
            i32.const 2047
            i32.le_u
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              i32.store8 offset=1
              local.get 0
              local.get 1
              i32.const 6
              i32.shr_u
              i32.const 192
              i32.or
              i32.store8
              i32.const 2
              br 4 (;@1;)
            end
            local.get 1
            i32.const -8192
            i32.and
            i32.const 57344
            i32.ne
            local.get 1
            i32.const 55296
            i32.ge_u
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              i32.store8 offset=2
              local.get 0
              local.get 1
              i32.const 12
              i32.shr_u
              i32.const 224
              i32.or
              i32.store8
              local.get 0
              local.get 1
              i32.const 6
              i32.shr_u
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              i32.store8 offset=1
              i32.const 3
              br 4 (;@1;)
            end
            local.get 1
            i32.const 65536
            i32.sub
            i32.const 1048575
            i32.le_u
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              i32.store8 offset=3
              local.get 0
              local.get 1
              i32.const 18
              i32.shr_u
              i32.const 240
              i32.or
              i32.store8
              local.get 0
              local.get 1
              i32.const 6
              i32.shr_u
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              i32.store8 offset=2
              local.get 0
              local.get 1
              i32.const 12
              i32.shr_u
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              i32.store8 offset=1
              i32.const 4
              br 4 (;@1;)
            end
            i32.const 7864
            i32.const 25
            i32.store
          end
          i32.const -1
        else
          i32.const 1
        end
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.store8
      i32.const 1
    end)
  (func (;20;) (type 0) (param i32) (result i32)
    local.get 0
    i32.load offset=60
    call 2
    call 18)
  (func (;21;) (type 4) (param i32 i64 i32) (result i64)
    (local i32)
    local.get 0
    i32.load offset=60
    local.set 3
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 3
    local.get 1
    local.get 2
    i32.const 255
    i32.and
    local.get 0
    i32.const 8
    i32.add
    call 3
    call 18
    local.set 2
    local.get 0
    i64.load offset=8
    local.set 1
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    i64.const -1
    local.get 1
    local.get 2
    select)
  (func (;22;) (type 2) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          i32.const 7940
          i32.load
          local.tee 5
          i32.const 2
          i32.shr_u
          local.tee 0
          i32.const 3
          i32.and
          if  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.const -1
              i32.xor
              i32.const 1
              i32.and
              i32.const 2
              i32.add
              local.tee 2
              i32.const 3
              i32.shl
              local.tee 6
              i32.const 7980
              i32.add
              local.tee 1
              local.get 6
              i32.load offset=7988
              local.tee 3
              i32.load offset=8
              local.tee 0
              i32.eq
              if  ;; label = @6
                i32.const 7940
                local.get 5
                i32.const -2
                local.get 2
                i32.rotl
                i32.and
                i32.store
                br 1 (;@5;)
              end
              local.get 0
              i32.const 7956
              i32.load
              i32.lt_u
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=12
              local.get 3
              i32.ne
              br_if 2 (;@3;)
              local.get 0
              local.get 1
              i32.store offset=12
              local.get 1
              local.get 0
              i32.store offset=8
            end
            local.get 3
            i32.const 8
            i32.add
            local.set 0
            local.get 3
            local.get 6
            i32.const 3
            i32.or
            i32.store offset=4
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 3
            i32.load offset=4
            i32.const 1
            i32.or
            i32.store offset=4
            br 3 (;@1;)
          end
          block  ;; label = @4
            i32.const 7948
            i32.load
            local.tee 8
            i32.const 16
            i32.ge_u
            br_if 0 (;@4;)
            local.get 0
            if  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.const 2
                i32.shl
                i32.const -8
                i32.and
                i32.ctz
                local.tee 4
                i32.const 3
                i32.shl
                local.tee 3
                i32.const 7980
                i32.add
                local.tee 2
                local.get 3
                i32.load offset=7988
                local.tee 0
                i32.load offset=8
                local.tee 1
                i32.eq
                if  ;; label = @7
                  i32.const 7940
                  local.get 5
                  i32.const -2
                  local.get 4
                  i32.rotl
                  i32.and
                  local.tee 5
                  i32.store
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 7956
                i32.load
                i32.lt_u
                br_if 3 (;@3;)
                local.get 1
                i32.load offset=12
                local.get 0
                i32.ne
                br_if 3 (;@3;)
                local.get 1
                local.get 2
                i32.store offset=12
                local.get 2
                local.get 1
                i32.store offset=8
              end
              local.get 0
              i32.const 19
              i32.store offset=4
              local.get 0
              i32.const 16
              i32.add
              local.tee 2
              local.get 3
              i32.const 16
              i32.sub
              local.tee 6
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 0
              local.get 3
              i32.add
              local.get 6
              i32.store
              local.get 8
              if  ;; label = @6
                local.get 8
                i32.const -8
                i32.and
                i32.const 7980
                i32.add
                local.set 1
                i32.const 7960
                i32.load
                local.set 3
                block  ;; label = @7
                  local.get 5
                  i32.const 1
                  local.get 8
                  i32.const 3
                  i32.shr_u
                  i32.shl
                  local.tee 4
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    i32.const 7940
                    local.get 4
                    local.get 5
                    i32.or
                    i32.store
                    local.get 1
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.load offset=8
                  local.tee 4
                  i32.const 7956
                  i32.load
                  i32.lt_u
                  br_if 4 (;@3;)
                end
                local.get 1
                local.get 3
                i32.store offset=8
                local.get 4
                local.get 3
                i32.store offset=12
                local.get 3
                local.get 1
                i32.store offset=12
                local.get 3
                local.get 4
                i32.store offset=8
              end
              local.get 0
              i32.const 8
              i32.add
              local.set 0
              i32.const 7960
              local.get 2
              i32.store
              i32.const 7948
              local.get 6
              i32.store
              br 4 (;@1;)
            end
            i32.const 7944
            i32.load
            local.tee 11
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            i32.ctz
            i32.const 2
            i32.shl
            i32.load offset=8244
            local.tee 1
            i32.load offset=4
            i32.const -8
            i32.and
            i32.const 16
            i32.sub
            local.set 3
            local.get 1
            local.set 2
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=16
                local.tee 0
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=20
                  local.tee 0
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.load offset=4
                i32.const -8
                i32.and
                i32.const 16
                i32.sub
                local.tee 1
                local.get 3
                local.get 1
                local.get 3
                i32.lt_u
                local.tee 1
                select
                local.set 3
                local.get 0
                local.get 2
                local.get 1
                select
                local.set 2
                local.get 0
                local.set 1
                br 1 (;@5;)
              end
            end
            local.get 2
            i32.const 7956
            i32.load
            local.tee 9
            i32.lt_u
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=24
            local.set 7
            block  ;; label = @5
              local.get 2
              local.get 2
              i32.load offset=12
              local.tee 0
              i32.ne
              if  ;; label = @6
                local.get 2
                i32.load offset=8
                local.tee 1
                local.get 9
                i32.lt_u
                br_if 3 (;@3;)
                local.get 1
                i32.load offset=12
                local.get 2
                i32.ne
                br_if 3 (;@3;)
                local.get 0
                i32.load offset=8
                local.get 2
                i32.ne
                br_if 3 (;@3;)
                local.get 1
                local.get 0
                i32.store offset=12
                local.get 0
                local.get 1
                i32.store offset=8
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 2
                i32.load offset=20
                local.tee 1
                if (result i32)  ;; label = @7
                  local.get 2
                  i32.const 20
                  i32.add
                else
                  local.get 2
                  i32.load offset=16
                  local.tee 1
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 16
                  i32.add
                end
                local.set 4
                loop  ;; label = @7
                  local.get 4
                  local.set 6
                  local.get 1
                  local.tee 0
                  i32.const 20
                  i32.add
                  local.set 4
                  local.get 0
                  i32.load offset=20
                  local.tee 1
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 16
                  i32.add
                  local.set 4
                  local.get 0
                  i32.load offset=16
                  local.tee 1
                  br_if 0 (;@7;)
                end
                local.get 6
                local.get 9
                i32.lt_u
                br_if 3 (;@3;)
                local.get 6
                i32.const 0
                i32.store
                br 1 (;@5;)
              end
              i32.const 0
              local.set 0
            end
            block  ;; label = @5
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 2
                i32.load offset=28
                local.tee 4
                i32.const 2
                i32.shl
                local.tee 1
                i32.load offset=8244
                local.get 2
                i32.eq
                if  ;; label = @7
                  local.get 1
                  i32.const 8244
                  i32.add
                  local.get 0
                  i32.store
                  local.get 0
                  br_if 1 (;@6;)
                  i32.const 7944
                  local.get 11
                  i32.const -2
                  local.get 4
                  i32.rotl
                  i32.and
                  i32.store
                  br 2 (;@5;)
                end
                local.get 7
                local.get 9
                i32.lt_u
                br_if 3 (;@3;)
                block  ;; label = @7
                  local.get 2
                  local.get 7
                  i32.load offset=16
                  i32.eq
                  if  ;; label = @8
                    local.get 7
                    local.get 0
                    i32.store offset=16
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 0
                  i32.store offset=20
                end
                local.get 0
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 9
              i32.lt_u
              br_if 2 (;@3;)
              local.get 0
              local.get 7
              i32.store offset=24
              local.get 2
              i32.load offset=16
              local.tee 1
              if  ;; label = @6
                local.get 1
                local.get 9
                i32.lt_u
                br_if 3 (;@3;)
                local.get 0
                local.get 1
                i32.store offset=16
                local.get 1
                local.get 0
                i32.store offset=24
              end
              local.get 2
              i32.load offset=20
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 9
              i32.lt_u
              br_if 2 (;@3;)
              local.get 0
              local.get 1
              i32.store offset=20
              local.get 1
              local.get 0
              i32.store offset=24
            end
            block  ;; label = @5
              local.get 3
              i32.const 15
              i32.le_u
              if  ;; label = @6
                local.get 2
                local.get 3
                i32.const 16
                i32.add
                local.tee 0
                i32.const 3
                i32.or
                i32.store offset=4
                local.get 0
                local.get 2
                i32.add
                local.tee 0
                local.get 0
                i32.load offset=4
                i32.const 1
                i32.or
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 2
              i32.const 19
              i32.store offset=4
              local.get 2
              i32.const 16
              i32.add
              local.tee 6
              local.get 3
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 3
              local.get 6
              i32.add
              local.get 3
              i32.store
              local.get 8
              if  ;; label = @6
                local.get 8
                i32.const -8
                i32.and
                i32.const 7980
                i32.add
                local.set 1
                i32.const 7960
                i32.load
                local.set 0
                block  ;; label = @7
                  i32.const 1
                  local.get 8
                  i32.const 3
                  i32.shr_u
                  i32.shl
                  local.tee 4
                  local.get 5
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    i32.const 7940
                    local.get 4
                    local.get 5
                    i32.or
                    i32.store
                    local.get 1
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.load offset=8
                  local.tee 4
                  local.get 9
                  i32.lt_u
                  br_if 4 (;@3;)
                end
                local.get 1
                local.get 0
                i32.store offset=8
                local.get 4
                local.get 0
                i32.store offset=12
                local.get 0
                local.get 1
                i32.store offset=12
                local.get 0
                local.get 4
                i32.store offset=8
              end
              i32.const 7960
              local.get 6
              i32.store
              i32.const 7948
              local.get 3
              i32.store
            end
            local.get 2
            i32.const 8
            i32.add
            local.set 0
            br 3 (;@1;)
          end
          i32.const 7948
          i32.load
          local.tee 0
          i32.const 16
          i32.ge_u
          if  ;; label = @4
            i32.const 7960
            i32.load
            local.set 3
            block  ;; label = @5
              local.get 0
              i32.const 16
              i32.sub
              local.tee 1
              i32.const 16
              i32.ge_u
              if  ;; label = @6
                local.get 3
                i32.const 16
                i32.add
                local.tee 2
                local.get 1
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 0
                local.get 3
                i32.add
                local.get 1
                i32.store
                local.get 3
                i32.const 19
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 3
              local.get 0
              i32.const 3
              i32.or
              i32.store offset=4
              local.get 0
              local.get 3
              i32.add
              local.tee 0
              local.get 0
              i32.load offset=4
              i32.const 1
              i32.or
              i32.store offset=4
              i32.const 0
              local.set 1
            end
            i32.const 7948
            local.get 1
            i32.store
            i32.const 7960
            local.get 2
            i32.store
            local.get 3
            i32.const 8
            i32.add
            local.set 0
            br 3 (;@1;)
          end
          i32.const 7952
          i32.load
          local.tee 2
          i32.const 16
          i32.gt_u
          if  ;; label = @4
            i32.const 7952
            local.get 2
            i32.const 16
            i32.sub
            local.tee 3
            i32.store
            i32.const 7964
            i32.const 7964
            i32.load
            local.tee 0
            i32.const 16
            i32.add
            local.tee 1
            i32.store
            local.get 1
            local.get 3
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 0
            i32.const 19
            i32.store offset=4
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            br 3 (;@1;)
          end
          i32.const 0
          local.set 0
          block (result i32)  ;; label = @4
            i32.const 8412
            i32.load
            if  ;; label = @5
              i32.const 8420
              i32.load
              br 1 (;@4;)
            end
            i32.const 8424
            i64.const -1
            i64.store align=4
            i32.const 8416
            i64.const 17592186048512
            i64.store align=4
            i32.const 8412
            local.get 10
            i32.const 12
            i32.add
            i32.const -16
            i32.and
            i32.const 1431655768
            i32.xor
            i32.store
            i32.const 8432
            i32.const 0
            i32.store
            i32.const 8384
            i32.const 0
            i32.store
            i32.const 4096
          end
          local.tee 3
          i32.const 63
          i32.add
          local.tee 5
          i32.const 0
          local.get 3
          i32.sub
          local.tee 6
          i32.and
          local.tee 4
          i32.const 16
          i32.le_u
          br_if 2 (;@1;)
          i32.const 8380
          i32.load
          local.tee 3
          if  ;; label = @4
            i32.const 8372
            i32.load
            local.tee 1
            local.get 4
            i32.add
            local.tee 7
            local.get 1
            i32.le_u
            br_if 3 (;@1;)
            local.get 3
            local.get 7
            i32.lt_u
            br_if 3 (;@1;)
          end
          block  ;; label = @4
            block  ;; label = @5
              i32.const 8384
              i32.load8_u
              i32.const 4
              i32.and
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        i32.const 7964
                        i32.load
                        local.tee 3
                        if  ;; label = @11
                          i32.const 8388
                          local.set 0
                          loop  ;; label = @12
                            local.get 0
                            i32.load
                            local.tee 1
                            local.get 3
                            i32.le_u
                            if  ;; label = @13
                              local.get 3
                              local.get 1
                              local.get 0
                              i32.load offset=4
                              i32.add
                              i32.lt_u
                              br_if 3 (;@10;)
                            end
                            local.get 0
                            i32.load offset=8
                            local.tee 0
                            br_if 0 (;@12;)
                          end
                        end
                        i32.const 0
                        call 23
                        local.tee 2
                        i32.const -1
                        i32.eq
                        br_if 3 (;@7;)
                        local.get 4
                        local.set 5
                        i32.const 8416
                        i32.load
                        local.tee 0
                        i32.const 1
                        i32.sub
                        local.tee 3
                        local.get 2
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.get 2
                          i32.sub
                          local.get 2
                          local.get 3
                          i32.add
                          i32.const 0
                          local.get 0
                          i32.sub
                          i32.and
                          i32.add
                          local.set 5
                        end
                        local.get 5
                        i32.const 16
                        i32.le_u
                        br_if 3 (;@7;)
                        i32.const 8380
                        i32.load
                        local.tee 0
                        if  ;; label = @11
                          i32.const 8372
                          i32.load
                          local.tee 3
                          local.get 5
                          i32.add
                          local.tee 1
                          local.get 3
                          i32.le_u
                          br_if 4 (;@7;)
                          local.get 0
                          local.get 1
                          i32.lt_u
                          br_if 4 (;@7;)
                        end
                        local.get 5
                        call 23
                        local.tee 0
                        local.get 2
                        i32.ne
                        br_if 1 (;@9;)
                        br 5 (;@5;)
                      end
                      local.get 5
                      local.get 2
                      i32.sub
                      local.get 6
                      i32.and
                      local.tee 5
                      call 23
                      local.tee 2
                      local.get 0
                      i32.load
                      local.get 0
                      i32.load offset=4
                      i32.add
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 2
                      local.set 0
                    end
                    block  ;; label = @9
                      local.get 0
                      i32.const -1
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const 64
                      i32.ge_u
                      br_if 0 (;@9;)
                      i32.const 8420
                      i32.load
                      local.tee 3
                      i32.const 63
                      local.get 5
                      i32.sub
                      i32.add
                      i32.const 0
                      local.get 3
                      i32.sub
                      i32.and
                      local.tee 3
                      call 23
                      i32.const -1
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 3
                      local.get 5
                      i32.add
                      local.set 5
                      local.get 0
                      local.set 2
                      br 4 (;@5;)
                    end
                    local.get 0
                    local.set 2
                    local.get 0
                    i32.const -1
                    i32.ne
                    br_if 3 (;@5;)
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.const -1
                  i32.ne
                  br_if 2 (;@5;)
                end
                i32.const 8384
                i32.const 8384
                i32.load
                i32.const 4
                i32.or
                i32.store
              end
              local.get 4
              call 23
              local.set 2
              i32.const 0
              call 23
              local.set 0
              local.get 2
              i32.const -1
              i32.eq
              br_if 1 (;@4;)
              local.get 0
              i32.const -1
              i32.eq
              br_if 1 (;@4;)
              local.get 0
              local.get 2
              i32.le_u
              br_if 1 (;@4;)
              local.get 0
              local.get 2
              i32.sub
              local.tee 5
              i32.const 56
              i32.le_u
              br_if 1 (;@4;)
            end
            i32.const 8372
            i32.const 8372
            i32.load
            local.get 5
            i32.add
            local.tee 0
            i32.store
            i32.const 8376
            i32.load
            local.get 0
            i32.lt_u
            if  ;; label = @5
              i32.const 8376
              local.get 0
              i32.store
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  i32.const 7964
                  i32.load
                  local.tee 3
                  if  ;; label = @8
                    i32.const 8388
                    local.set 0
                    loop  ;; label = @9
                      local.get 2
                      local.get 0
                      i32.load
                      local.tee 1
                      local.get 0
                      i32.load offset=4
                      local.tee 4
                      i32.add
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 0
                      i32.load offset=8
                      local.tee 0
                      br_if 0 (;@9;)
                    end
                    br 2 (;@6;)
                  end
                  i32.const 7956
                  i32.load
                  local.tee 0
                  i32.const 0
                  local.get 0
                  local.get 2
                  i32.le_u
                  select
                  i32.eqz
                  if  ;; label = @8
                    i32.const 7956
                    local.get 2
                    i32.store
                  end
                  i32.const 0
                  local.set 0
                  i32.const 8392
                  local.get 5
                  i32.store
                  i32.const 8388
                  local.get 2
                  i32.store
                  i32.const 7972
                  i32.const -1
                  i32.store
                  i32.const 7976
                  i32.const 8412
                  i32.load
                  i32.store
                  i32.const 8400
                  i32.const 0
                  i32.store
                  loop  ;; label = @8
                    local.get 0
                    i32.const 3
                    i32.shl
                    local.tee 3
                    local.get 3
                    i32.const 7980
                    i32.add
                    local.tee 1
                    i32.store offset=7988
                    local.get 3
                    local.get 1
                    i32.store offset=7992
                    local.get 0
                    i32.const 1
                    i32.add
                    local.tee 0
                    i32.const 32
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  i32.const 7952
                  local.get 5
                  i32.const 40
                  i32.sub
                  local.tee 0
                  i32.const 0
                  local.get 2
                  i32.sub
                  i32.const 7
                  i32.and
                  local.tee 3
                  i32.sub
                  local.tee 1
                  i32.store
                  i32.const 7964
                  local.get 2
                  local.get 3
                  i32.add
                  local.tee 3
                  i32.store
                  local.get 3
                  local.get 1
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get 0
                  local.get 2
                  i32.add
                  i32.const 40
                  i32.store offset=4
                  i32.const 7968
                  i32.const 8428
                  i32.load
                  i32.store
                  br 2 (;@5;)
                end
                local.get 2
                local.get 3
                i32.le_u
                br_if 0 (;@6;)
                local.get 1
                local.get 3
                i32.gt_u
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=12
                i32.const 8
                i32.and
                br_if 0 (;@6;)
                local.get 0
                local.get 4
                local.get 5
                i32.add
                i32.store offset=4
                i32.const 7964
                local.get 3
                i32.const 0
                local.get 3
                i32.sub
                i32.const 7
                i32.and
                local.tee 0
                i32.add
                local.tee 1
                i32.store
                i32.const 7952
                i32.const 7952
                i32.load
                local.get 5
                i32.add
                local.tee 2
                local.get 0
                i32.sub
                local.tee 0
                i32.store
                local.get 1
                local.get 0
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 2
                local.get 3
                i32.add
                i32.const 40
                i32.store offset=4
                i32.const 7968
                i32.const 8428
                i32.load
                i32.store
                br 1 (;@5;)
              end
              i32.const 7956
              i32.load
              local.get 2
              i32.gt_u
              if  ;; label = @6
                i32.const 7956
                local.get 2
                i32.store
              end
              local.get 2
              local.get 5
              i32.add
              local.set 1
              i32.const 8388
              local.set 0
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  local.get 0
                  i32.load
                  local.tee 4
                  i32.ne
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=8
                    local.tee 0
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 0
                i32.load8_u offset=12
                i32.const 8
                i32.and
                i32.eqz
                br_if 4 (;@2;)
              end
              i32.const 8388
              local.set 0
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load
                  local.tee 1
                  local.get 3
                  i32.le_u
                  if  ;; label = @8
                    local.get 3
                    local.get 1
                    local.get 0
                    i32.load offset=4
                    i32.add
                    local.tee 1
                    i32.lt_u
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  i32.load offset=8
                  local.set 0
                  br 1 (;@6;)
                end
              end
              i32.const 7952
              local.get 5
              i32.const 40
              i32.sub
              local.tee 0
              i32.const 0
              local.get 2
              i32.sub
              i32.const 7
              i32.and
              local.tee 4
              i32.sub
              local.tee 6
              i32.store
              i32.const 7964
              local.get 2
              local.get 4
              i32.add
              local.tee 4
              i32.store
              local.get 4
              local.get 6
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 0
              local.get 2
              i32.add
              i32.const 40
              i32.store offset=4
              i32.const 7968
              i32.const 8428
              i32.load
              i32.store
              local.get 3
              local.get 1
              i32.const 39
              local.get 1
              i32.sub
              i32.const 7
              i32.and
              i32.add
              i32.const 47
              i32.sub
              local.tee 0
              local.get 0
              local.get 3
              i32.const 16
              i32.add
              i32.lt_u
              select
              local.tee 4
              i32.const 27
              i32.store offset=4
              local.get 4
              i32.const 8396
              i64.load align=4
              i64.store offset=16 align=4
              local.get 4
              i32.const 8388
              i64.load align=4
              i64.store offset=8 align=4
              i32.const 8392
              local.get 5
              i32.store
              i32.const 8396
              local.get 4
              i32.const 8
              i32.add
              i32.store
              i32.const 8388
              local.get 2
              i32.store
              i32.const 8400
              i32.const 0
              i32.store
              local.get 4
              i32.const 24
              i32.add
              local.set 0
              loop  ;; label = @6
                local.get 0
                i32.const 7
                i32.store offset=4
                local.get 0
                i32.const 8
                i32.add
                local.set 2
                local.get 0
                i32.const 4
                i32.add
                local.set 0
                local.get 1
                local.get 2
                i32.gt_u
                br_if 0 (;@6;)
              end
              local.get 3
              local.get 4
              i32.eq
              br_if 0 (;@5;)
              local.get 4
              local.get 4
              i32.load offset=4
              i32.const -2
              i32.and
              i32.store offset=4
              local.get 3
              local.get 4
              local.get 3
              i32.sub
              local.tee 2
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 4
              local.get 2
              i32.store
              block (result i32)  ;; label = @6
                local.get 2
                i32.const 255
                i32.le_u
                if  ;; label = @7
                  local.get 2
                  i32.const 248
                  i32.and
                  i32.const 7980
                  i32.add
                  local.set 0
                  block  ;; label = @8
                    i32.const 7940
                    i32.load
                    local.tee 1
                    i32.const 1
                    local.get 2
                    i32.const 3
                    i32.shr_u
                    i32.shl
                    local.tee 2
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      i32.const 7940
                      local.get 1
                      local.get 2
                      i32.or
                      i32.store
                      local.get 0
                      local.set 1
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.load offset=8
                    local.tee 1
                    i32.const 7956
                    i32.load
                    i32.lt_u
                    br_if 5 (;@3;)
                  end
                  local.get 0
                  local.get 3
                  i32.store offset=8
                  local.get 1
                  local.get 3
                  i32.store offset=12
                  i32.const 12
                  local.set 2
                  i32.const 8
                  br 1 (;@6;)
                end
                i32.const 31
                local.set 0
                local.get 2
                i32.const 16777215
                i32.le_u
                if  ;; label = @7
                  local.get 2
                  i32.const 38
                  local.get 2
                  i32.const 8
                  i32.shr_u
                  i32.clz
                  local.tee 0
                  i32.sub
                  i32.shr_u
                  i32.const 1
                  i32.and
                  local.get 0
                  i32.const 1
                  i32.shl
                  i32.or
                  i32.const 62
                  i32.xor
                  local.set 0
                end
                local.get 3
                local.get 0
                i32.store offset=28
                local.get 3
                i64.const 0
                i64.store offset=16 align=4
                local.get 0
                i32.const 2
                i32.shl
                i32.const 8244
                i32.add
                local.set 1
                block  ;; label = @7
                  block  ;; label = @8
                    i32.const 7944
                    i32.load
                    local.tee 4
                    i32.const 1
                    local.get 0
                    i32.shl
                    local.tee 5
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      i32.const 7944
                      local.get 4
                      local.get 5
                      i32.or
                      i32.store
                      local.get 1
                      local.get 3
                      i32.store
                      local.get 3
                      local.get 1
                      i32.store offset=24
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.const 25
                    local.get 0
                    i32.const 1
                    i32.shr_u
                    i32.sub
                    i32.const 0
                    local.get 0
                    i32.const 31
                    i32.ne
                    select
                    i32.shl
                    local.set 0
                    local.get 1
                    i32.load
                    local.set 4
                    loop  ;; label = @9
                      local.get 4
                      local.tee 1
                      i32.load offset=4
                      i32.const -8
                      i32.and
                      local.get 2
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 0
                      i32.const 29
                      i32.shr_u
                      local.set 4
                      local.get 0
                      i32.const 1
                      i32.shl
                      local.set 0
                      local.get 1
                      local.get 4
                      i32.const 4
                      i32.and
                      i32.add
                      local.tee 5
                      i32.load offset=16
                      local.tee 4
                      br_if 0 (;@9;)
                    end
                    local.get 5
                    i32.const 16
                    i32.add
                    local.tee 0
                    i32.const 7956
                    i32.load
                    i32.lt_u
                    br_if 5 (;@3;)
                    local.get 0
                    local.get 3
                    i32.store
                    local.get 3
                    local.get 1
                    i32.store offset=24
                  end
                  i32.const 8
                  local.set 2
                  local.get 3
                  local.tee 1
                  local.set 0
                  i32.const 12
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 7956
                i32.load
                local.tee 2
                i32.lt_u
                br_if 3 (;@3;)
                local.get 1
                i32.load offset=8
                local.tee 0
                local.get 2
                i32.lt_u
                br_if 3 (;@3;)
                local.get 0
                local.get 3
                i32.store offset=12
                local.get 1
                local.get 3
                i32.store offset=8
                local.get 3
                local.get 0
                i32.store offset=8
                i32.const 0
                local.set 0
                i32.const 24
                local.set 2
                i32.const 12
              end
              local.get 3
              i32.add
              local.get 1
              i32.store
              local.get 2
              local.get 3
              i32.add
              local.get 0
              i32.store
            end
            i32.const 7952
            i32.load
            local.tee 0
            i32.const 16
            i32.le_u
            br_if 0 (;@4;)
            i32.const 7952
            local.get 0
            i32.const 16
            i32.sub
            local.tee 3
            i32.store
            i32.const 7964
            i32.const 7964
            i32.load
            local.tee 0
            i32.const 16
            i32.add
            local.tee 1
            i32.store
            local.get 1
            local.get 3
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 0
            i32.const 19
            i32.store offset=4
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            br 3 (;@1;)
          end
          i32.const 7864
          i32.const 48
          i32.store
          i32.const 0
          local.set 0
          br 2 (;@1;)
        end
        call 11
        unreachable
      end
      local.get 0
      local.get 2
      i32.store
      local.get 0
      local.get 0
      i32.load offset=4
      local.get 5
      i32.add
      i32.store offset=4
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 0
        local.get 2
        i32.sub
        i32.const 7
        i32.and
        i32.add
        local.tee 9
        i32.const 19
        i32.store offset=4
        local.get 4
        i32.const 0
        local.get 4
        i32.sub
        i32.const 7
        i32.and
        i32.add
        local.tee 5
        local.get 9
        i32.const 16
        i32.add
        local.tee 6
        i32.sub
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            i32.const 7964
            i32.load
            local.get 5
            i32.eq
            if  ;; label = @5
              i32.const 7964
              local.get 6
              i32.store
              i32.const 7952
              i32.const 7952
              i32.load
              local.get 2
              i32.add
              local.tee 1
              i32.store
              local.get 6
              local.get 1
              i32.const 1
              i32.or
              i32.store offset=4
              br 1 (;@4;)
            end
            i32.const 7960
            i32.load
            local.get 5
            i32.eq
            if  ;; label = @5
              i32.const 7960
              local.get 6
              i32.store
              i32.const 7948
              i32.const 7948
              i32.load
              local.get 2
              i32.add
              local.tee 1
              i32.store
              local.get 6
              local.get 1
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 1
              local.get 6
              i32.add
              local.get 1
              i32.store
              br 1 (;@4;)
            end
            local.get 5
            i32.load offset=4
            local.tee 7
            i32.const 3
            i32.and
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 5
              i32.load offset=12
              local.set 1
              block  ;; label = @6
                local.get 7
                i32.const 255
                i32.le_u
                if  ;; label = @7
                  local.get 5
                  i32.load offset=8
                  local.tee 4
                  local.get 7
                  i32.const 248
                  i32.and
                  i32.const 7980
                  i32.add
                  local.tee 0
                  i32.ne
                  if  ;; label = @8
                    local.get 4
                    i32.const 7956
                    i32.load
                    i32.lt_u
                    br_if 5 (;@3;)
                    local.get 4
                    i32.load offset=12
                    local.get 5
                    i32.ne
                    br_if 5 (;@3;)
                  end
                  local.get 1
                  local.get 4
                  i32.eq
                  if  ;; label = @8
                    i32.const 7940
                    i32.const 7940
                    i32.load
                    i32.const -2
                    local.get 7
                    i32.const 3
                    i32.shr_u
                    i32.rotl
                    i32.and
                    i32.store
                    br 2 (;@6;)
                  end
                  local.get 0
                  local.get 1
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    i32.const 7956
                    i32.load
                    i32.lt_u
                    br_if 5 (;@3;)
                    local.get 1
                    i32.load offset=8
                    local.get 5
                    i32.ne
                    br_if 5 (;@3;)
                  end
                  local.get 4
                  local.get 1
                  i32.store offset=12
                  local.get 1
                  local.get 4
                  i32.store offset=8
                  br 1 (;@6;)
                end
                local.get 5
                i32.load offset=24
                local.set 8
                block  ;; label = @7
                  local.get 1
                  local.get 5
                  i32.ne
                  if  ;; label = @8
                    local.get 5
                    i32.load offset=8
                    local.tee 4
                    i32.const 7956
                    i32.load
                    i32.lt_u
                    br_if 5 (;@3;)
                    local.get 4
                    i32.load offset=12
                    local.get 5
                    i32.ne
                    br_if 5 (;@3;)
                    local.get 1
                    i32.load offset=8
                    local.get 5
                    i32.ne
                    br_if 5 (;@3;)
                    local.get 4
                    local.get 1
                    i32.store offset=12
                    local.get 1
                    local.get 4
                    i32.store offset=8
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=20
                    local.tee 4
                    if (result i32)  ;; label = @9
                      local.get 5
                      i32.const 20
                      i32.add
                    else
                      local.get 5
                      i32.load offset=16
                      local.tee 4
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 5
                      i32.const 16
                      i32.add
                    end
                    local.set 0
                    loop  ;; label = @9
                      local.get 0
                      local.set 3
                      local.get 4
                      local.tee 1
                      i32.const 20
                      i32.add
                      local.set 0
                      local.get 1
                      i32.load offset=20
                      local.tee 4
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const 16
                      i32.add
                      local.set 0
                      local.get 1
                      i32.load offset=16
                      local.tee 4
                      br_if 0 (;@9;)
                    end
                    local.get 3
                    i32.const 7956
                    i32.load
                    i32.lt_u
                    br_if 5 (;@3;)
                    local.get 3
                    i32.const 0
                    i32.store
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 1
                end
                local.get 8
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 5
                  i32.load offset=28
                  local.tee 0
                  i32.const 2
                  i32.shl
                  local.tee 4
                  i32.load offset=8244
                  local.get 5
                  i32.eq
                  if  ;; label = @8
                    local.get 4
                    i32.const 8244
                    i32.add
                    local.get 1
                    i32.store
                    local.get 1
                    br_if 1 (;@7;)
                    i32.const 7944
                    i32.const 7944
                    i32.load
                    i32.const -2
                    local.get 0
                    i32.rotl
                    i32.and
                    i32.store
                    br 2 (;@6;)
                  end
                  local.get 8
                  i32.const 7956
                  i32.load
                  i32.lt_u
                  br_if 4 (;@3;)
                  block  ;; label = @8
                    local.get 5
                    local.get 8
                    i32.load offset=16
                    i32.eq
                    if  ;; label = @9
                      local.get 8
                      local.get 1
                      i32.store offset=16
                      br 1 (;@8;)
                    end
                    local.get 8
                    local.get 1
                    i32.store offset=20
                  end
                  local.get 1
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 1
                i32.const 7956
                i32.load
                local.tee 0
                i32.lt_u
                br_if 3 (;@3;)
                local.get 1
                local.get 8
                i32.store offset=24
                local.get 5
                i32.load offset=16
                local.tee 4
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  i32.gt_u
                  br_if 4 (;@3;)
                  local.get 1
                  local.get 4
                  i32.store offset=16
                  local.get 4
                  local.get 1
                  i32.store offset=24
                end
                local.get 5
                i32.load offset=20
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 4
                i32.gt_u
                br_if 3 (;@3;)
                local.get 1
                local.get 4
                i32.store offset=20
                local.get 4
                local.get 1
                i32.store offset=24
              end
              local.get 7
              i32.const -8
              i32.and
              local.tee 1
              local.get 2
              i32.add
              local.set 2
              local.get 1
              local.get 5
              i32.add
              local.tee 5
              i32.load offset=4
              local.set 7
            end
            local.get 5
            local.get 7
            i32.const -2
            i32.and
            i32.store offset=4
            local.get 6
            local.get 2
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 2
            local.get 6
            i32.add
            local.get 2
            i32.store
            local.get 2
            i32.const 255
            i32.le_u
            if  ;; label = @5
              local.get 2
              i32.const 248
              i32.and
              i32.const 7980
              i32.add
              local.set 1
              block  ;; label = @6
                i32.const 7940
                i32.load
                local.tee 4
                i32.const 1
                local.get 2
                i32.const 3
                i32.shr_u
                i32.shl
                local.tee 2
                i32.and
                i32.eqz
                if  ;; label = @7
                  i32.const 7940
                  local.get 2
                  local.get 4
                  i32.or
                  i32.store
                  local.get 1
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 1
                i32.load offset=8
                local.tee 2
                i32.const 7956
                i32.load
                i32.lt_u
                br_if 3 (;@3;)
              end
              local.get 1
              local.get 6
              i32.store offset=8
              local.get 2
              local.get 6
              i32.store offset=12
              local.get 6
              local.get 1
              i32.store offset=12
              local.get 6
              local.get 2
              i32.store offset=8
              br 1 (;@4;)
            end
            i32.const 31
            local.set 1
            local.get 2
            i32.const 16777215
            i32.le_u
            if  ;; label = @5
              local.get 2
              i32.const 38
              local.get 2
              i32.const 8
              i32.shr_u
              i32.clz
              local.tee 1
              i32.sub
              i32.shr_u
              i32.const 1
              i32.and
              local.get 1
              i32.const 1
              i32.shl
              i32.or
              i32.const 62
              i32.xor
              local.set 1
            end
            local.get 6
            local.get 1
            i32.store offset=28
            local.get 6
            i64.const 0
            i64.store offset=16 align=4
            local.get 1
            i32.const 2
            i32.shl
            i32.const 8244
            i32.add
            local.set 4
            block  ;; label = @5
              block  ;; label = @6
                i32.const 7944
                i32.load
                local.tee 0
                i32.const 1
                local.get 1
                i32.shl
                local.tee 5
                i32.and
                i32.eqz
                if  ;; label = @7
                  i32.const 7944
                  local.get 0
                  local.get 5
                  i32.or
                  i32.store
                  local.get 4
                  local.get 6
                  i32.store
                  local.get 6
                  local.get 4
                  i32.store offset=24
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 25
                local.get 1
                i32.const 1
                i32.shr_u
                i32.sub
                i32.const 0
                local.get 1
                i32.const 31
                i32.ne
                select
                i32.shl
                local.set 1
                local.get 4
                i32.load
                local.set 0
                loop  ;; label = @7
                  local.get 0
                  local.tee 4
                  i32.load offset=4
                  i32.const -8
                  i32.and
                  local.get 2
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 1
                  i32.const 29
                  i32.shr_u
                  local.set 0
                  local.get 1
                  i32.const 1
                  i32.shl
                  local.set 1
                  local.get 4
                  local.get 0
                  i32.const 4
                  i32.and
                  i32.add
                  local.tee 5
                  i32.load offset=16
                  local.tee 0
                  br_if 0 (;@7;)
                end
                local.get 5
                i32.const 16
                i32.add
                local.tee 1
                i32.const 7956
                i32.load
                i32.lt_u
                br_if 3 (;@3;)
                local.get 1
                local.get 6
                i32.store
                local.get 6
                local.get 4
                i32.store offset=24
              end
              local.get 6
              local.get 6
              i32.store offset=12
              local.get 6
              local.get 6
              i32.store offset=8
              br 1 (;@4;)
            end
            local.get 4
            i32.const 7956
            i32.load
            local.tee 2
            i32.lt_u
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=8
            local.tee 1
            local.get 2
            i32.lt_u
            br_if 1 (;@3;)
            local.get 1
            local.get 6
            i32.store offset=12
            local.get 4
            local.get 6
            i32.store offset=8
            local.get 6
            i32.const 0
            i32.store offset=24
            local.get 6
            local.get 4
            i32.store offset=12
            local.get 6
            local.get 1
            i32.store offset=8
          end
          local.get 9
          i32.const 8
          i32.add
          br 1 (;@2;)
        end
        call 11
        unreachable
      end
      local.set 0
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  (func (;23;) (type 0) (param i32) (result i32)
    (local i32 i64)
    block  ;; label = @1
      local.get 0
      i64.extend_i32_u
      i64.const 7
      i64.add
      i64.const 8589934584
      i64.and
      i32.const 4140
      i32.load
      local.tee 0
      i64.extend_i32_u
      i64.add
      local.tee 2
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i32.wrap_i64
        local.tee 1
        memory.size
        i32.const 16
        i32.shl
        i32.le_u
        br_if 1 (;@1;)
        local.get 1
        call 4
        br_if 1 (;@1;)
      end
      i32.const 7864
      i32.const 48
      i32.store
      i32.const -1
      return
    end
    i32.const 4140
    local.get 1
    i32.store
    local.get 0)
  (func (;24;) (type 3)
    i32.const 73984
    global.set 2
    i32.const 8448
    global.set 1)
  (func (;25;) (type 2) (result i32)
    global.get 0
    global.get 1
    i32.sub)
  (func (;26;) (type 2) (result i32)
    global.get 2)
  (func (;27;) (type 2) (result i32)
    global.get 1)
  (func (;28;) (type 10) (param i32)
    local.get 0
    global.set 0)
  (func (;29;) (type 0) (param i32) (result i32)
    global.get 0
    local.get 0
    i32.sub
    i32.const -16
    i32.and
    local.tee 0
    global.set 0
    local.get 0)
  (func (;30;) (type 2) (result i32)
    global.get 0)
  (func (;31;) (type 0) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 3984
      i32.load
      if  ;; label = @2
        i32.const 3984
        i32.load
        call 31
        local.set 1
      end
      i32.const 4136
      i32.load
      if  ;; label = @2
        i32.const 4136
        i32.load
        call 31
        local.get 1
        i32.or
        local.set 1
      end
      i32.const 7872
      i32.load
      local.tee 0
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=20
          local.get 0
          i32.load offset=28
          i32.ne
          if  ;; label = @4
            local.get 0
            call 31
            local.get 1
            i32.or
            local.set 1
          end
          local.get 0
          i32.load offset=56
          local.tee 0
          br_if 0 (;@3;)
        end
      end
      local.get 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.get 0
      i32.load offset=28
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.const 0
      local.get 0
      i32.load offset=36
      call_indirect (type 1)
      drop
      local.get 0
      i32.load offset=20
      br_if 0 (;@1;)
      i32.const -1
      return
    end
    local.get 0
    i32.load offset=4
    local.tee 1
    local.get 0
    i32.load offset=8
    local.tee 2
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      i32.sub
      i64.extend_i32_s
      i32.const 1
      local.get 0
      i32.load offset=40
      call_indirect (type 4)
      drop
    end
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 0
    i64.const 0
    i64.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    i32.const 0)
  (func (;32;) (type 11) (param i32 i32)
    i32.const 8436
    i32.load
    i32.eqz
    if  ;; label = @1
      i32.const 8440
      local.get 1
      i32.store
      i32.const 8436
      local.get 0
      i32.store
    end)
  (func (;33;) (type 0) (param i32) (result i32)
    (local i32)
    i32.const 1034
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.const 153
      i32.gt_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 0
          br 1 (;@2;)
        end
        local.get 0
        i32.const 1
        i32.shl
        i32.load16_u offset=1584
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 1892
      i32.add
      local.set 1
    end
    local.get 1)
  (table (;0;) 6 6 funcref)
  (memory (;0;) 258 32768)
  (global (;0;) (mut i32) (i32.const 73984))
  (global (;1;) (mut i32) (i32.const 0))
  (global (;2;) (mut i32) (i32.const 0))
  (global (;3;) i32 (i32.const 1024))
  (global (;4;) i32 (i32.const 3838))
  (export "memory" (memory 0))
  (export "__wasm_call_ctors" (func 5))
  (export "main" (func 6))
  (export "fflush" (func 31))
  (export "__indirect_function_table" (table 0))
  (export "strerror" (func 33))
  (export "emscripten_stack_get_end" (func 27))
  (export "emscripten_stack_get_base" (func 26))
  (export "setThrew" (func 32))
  (export "emscripten_stack_init" (func 24))
  (export "emscripten_stack_get_free" (func 25))
  (export "_emscripten_stack_restore" (func 28))
  (export "_emscripten_stack_alloc" (func 29))
  (export "emscripten_stack_get_current" (func 30))
  (export "__rodata_start" (global 3))
  (export "__rodata_end" (global 4))
  (elem (;0;) (i32.const 1) func 9 8 10 20 21)
  (data (;0;) (i32.const 1024) "-+   0X0x\00Unknown error\00(null)\00key=%d tier=%d rounds=%d score=%d\0a")
  (data (;1;) (i32.const 1104) "\19\00\0b\00\19\19\19\00\00\00\00\05\00\00\00\00\00\00\09\00\00\00\00\0b\00\00\00\00\00\00\00\00\19\00\0a\0a\19\19\19\03\0a\07\00\01\00\09\0b\18\00\00\09\06\0b\00\00\0b\00\06\19\00\00\00\19\19\19")
  (data (;2;) (i32.const 1185) "\0e\00\00\00\00\00\00\00\00\19\00\0b\0d\19\19\19\00\0d\00\00\02\00\09\0e\00\00\00\09\00\0e\00\00\0e")
  (data (;3;) (i32.const 1243) "\0c")
  (data (;4;) (i32.const 1255) "\13\00\00\00\00\13\00\00\00\00\09\0c\00\00\00\00\00\0c\00\00\0c")
  (data (;5;) (i32.const 1301) "\10")
  (data (;6;) (i32.const 1313) "\0f\00\00\00\04\0f\00\00\00\00\09\10\00\00\00\00\00\10\00\00\10")
  (data (;7;) (i32.const 1359) "\12")
  (data (;8;) (i32.const 1371) "\11\00\00\00\00\11\00\00\00\00\09\12\00\00\00\00\00\12\00\00\12\00\00\1a\00\00\00\1a\1a\1a")
  (data (;9;) (i32.const 1426) "\1a\00\00\00\1a\1a\1a\00\00\00\00\00\00\09")
  (data (;10;) (i32.const 1475) "\14")
  (data (;11;) (i32.const 1487) "\17\00\00\00\00\17\00\00\00\00\09\14\00\00\00\00\00\14\00\00\14")
  (data (;12;) (i32.const 1533) "\16")
  (data (;13;) (i32.const 1545) "\15\00\00\00\00\15\00\00\00\00\09\16\00\00\00\00\00\16\00\00\16\00\000123456789ABCDEF\00\00\a0\02N\00\eb\01\a7\05~\05 \01u\06\18\03\86\04\fa\00\b9\03,\03\fd\05\b7\01\8a\01z\03\bc\04\1e\00\fa\06\a2\00=\03I\03\d7\01\00\04\08\00\93\06\08\01\8f\02\06\02*\06_\02\b7\02\fa\02X\03\d9\04+\07\ca\02\bd\05\e1\05\cd\05\dc\02\10\06@\02x\00}\02g\03a\04\ec\00\e5\03\0a\05\d4\00\cc\03>\06O\02v\01\98\03\af\04\00\00D\00\10\02\ae\00\ae\03`\00\fa\01w\04!\05\eb\04+\00`\01A\01\92\00\a9\06\a3\01n\02N\01")
  (data (;14;) (i32.const 1784) "\13\04\00\00\00\00\00\00\00\00*\02")
  (data (;15;) (i32.const 1816) "'\049\04H\04")
  (data (;16;) (i32.const 1838) "\92\04")
  (data (;17;) (i32.const 1858) "8\05R\05`\05S\06\00\00\ca\01\bb\06\00\00\d2\06\00\00\e9\06\09\07\19\07>\07Y\07i\07~\07Success\00Illegal byte sequence\00Domain error\00Result not representable\00Not a tty\00Permission denied\00Operation not permitted\00No such file or directory\00No such process\00File exists\00Value too large for defined data type\00No space left on device\00Out of memory\00Resource busy\00Interrupted system call\00Resource temporarily unavailable\00Invalid seek\00Cross-device link\00Read-only file system\00Directory not empty\00Connection reset by peer\00Operation timed out\00Connection refused\00Host is down\00Host is unreachable\00Address in use\00Broken pipe\00I/O error\00No such device or address\00Block device required\00No such device\00Not a directory\00Is a directory\00Text file busy\00Exec format error\00Invalid argument\00Argument list too long\00Symbolic link loop\00Filename too long\00Too many open files in system\00No file descriptors available\00Bad file descriptor\00No child process\00Bad address\00File too large\00Too many links\00No locks available\00Resource deadlock would occur\00State not recoverable\00Owner died\00Operation canceled\00Function not implemented\00No message of desired type\00Identifier removed\00Device not a stream\00No data available\00Device timeout\00Out of streams resources\00Link has been severed\00Protocol error\00Bad message\00File descriptor in bad state\00Not a socket\00Destination address required\00Message too large\00Protocol wrong type for socket\00Protocol not available\00Protocol not supported\00Socket type not supported\00Not supported\00Protocol family not supported\00Address family not supported by protocol\00Address not available\00Network is down\00Network unreachable\00Connection reset by network\00Connection aborted\00No buffer space available\00Socket is connected\00Socket not connected\00Cannot send after socket shutdown\00Operation already in progress\00Operation in progress\00Stale file handle\00Data consistency error\00Resource not available\00Remote I/O error\00Quota exceeded\00No medium found\00Wrong medium type\00Multihop attempted\00Required key not available\00Key has expired\00Key has been revoked\00Key was rejected by service")
  (data (;18;) (i32.const 3840) "\05")
  (data (;19;) (i32.const 3852) "\01")
  (data (;20;) (i32.const 3876) "\02\00\00\00\03\00\00\00\b8\1a\00\00\00\04")
  (data (;21;) (i32.const 3900) "\01")
  (data (;22;) (i32.const 3916) "\ff\ff\ff\ff\0a")
  (data (;23;) (i32.const 3985) "\0f\00\00\e4\1e\00\00\05")
  (data (;24;) (i32.const 4004) "\04")
  (data (;25;) (i32.const 4028) "\02\00\00\00\05\00\00\00\04\1f")
  (data (;26;) (i32.const 4052) "\02")
  (data (;27;) (i32.const 4068) "\ff\ff\ff\ff\ff\ff\ff\ff")
  (data (;28;) (i32.const 4136) "\98\0f\00\00\00!\01"))

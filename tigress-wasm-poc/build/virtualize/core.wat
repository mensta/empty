(module
  (type (;0;) (func (param i32) (result i32)))
  (type (;1;) (func (param i32 i32 i32) (result i32)))
  (type (;2;) (func (result i32)))
  (type (;3;) (func (param i32 i32 i32 i32) (result i32)))
  (type (;4;) (func))
  (type (;5;) (func (param i32 i64 i32) (result i64)))
  (type (;6;) (func (param i32 i32 i32)))
  (type (;7;) (func (param i32 i32 i32 i32 i32)))
  (type (;8;) (func (param i32 i32) (result i32)))
  (type (;9;) (func (param i32)))
  (type (;10;) (func (param i32 i32)))
  (import "wasi_snapshot_preview1" "fd_write" (func (;0;) (type 3)))
  (func (;1;) (type 4)
    call 15)
  (func (;2;) (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i32.const 4483
    i32.const 55
    i32.store8
    i32.const 4481
    i32.const 21248
    i32.store16 align=1
    i32.const 4477
    i32.const 135191
    i32.store align=1
    i32.const 4469
    i64.const 20254215251
    i64.store align=1
    i32.const 4461
    i64.const 2268139180800
    i64.store align=1
    i32.const 4453
    i64.const 5206892871680
    i64.store align=1
    i32.const 4445
    i64.const 341147671807923968
    i64.store align=1
    i32.const 4437
    i64.const 39269941365843
    i64.store align=1
    i32.const 4429
    i64.const 20333985792
    i64.store align=1
    i32.const 4421
    i64.const 101422251081076759
    i64.store align=1
    i32.const 4413
    i64.const 2268128608256
    i64.store align=1
    i32.const 4405
    i64.const 2501468118028234581
    i64.store align=1
    i32.const 4397
    i64.const 5980780314007896064
    i64.store align=1
    i32.const 4389
    i64.const -4372879789455906889
    i64.store align=1
    i32.const 4381
    i64.const -1182336627629
    i64.store align=1
    i32.const 4373
    i64.const 2285308477440
    i64.store align=1
    i32.const 4365
    i64.const 101330991650707262
    i64.store align=1
    i32.const 4357
    i64.const 489943480848621416
    i64.store align=1
    i32.const 4349
    i64.const 5980780314007896064
    i64.store align=1
    i32.const 4341
    i64.const 4899423838970728
    i64.store align=1
    i32.const 4333
    i64.const 2268128608256
    i64.store align=1
    i32.const 4325
    i64.const 339808588262277122
    i64.store align=1
    i32.const 4317
    i64.const 1159395429105800960
    i64.store align=1
    i32.const 4309
    i64.const 24975234826249
    i64.store align=1
    i32.const 4301
    i64.const -5765642163475836905
    i64.store align=1
    i32.const 4296
    i32.const 104
    i32.store8
    i32.const 4290
    i32.const 309054
    i32.store align=2
    i32.const 4282
    i64.const -3692164087636033004
    i64.store align=2
    i32.const 4274
    i64.const 1657324662895956736
    i64.store align=2
    i32.const 4266
    i64.const 580642316222464
    i64.store align=2
    i32.const 4258
    i64.const 341147671807923968
    i64.store align=2
    i32.const 4250
    i64.const 45867008676608
    i64.store align=2
    i32.const 4242
    i64.const 5208201494528
    i64.store align=2
    i32.const 4234
    i64.const 173479845119004695
    i64.store align=2
    i32.const 4226
    i64.const 2268128608256
    i64.store align=2
    i32.const 4218
    i64.const 2501468118028234526
    i64.store align=2
    i32.const 4210
    i64.const 1745244928
    i64.store align=2
    i32.const 4202
    i64.const 580640923713539
    i64.store align=2
    i32.const 4194
    i64.const 7493989781617458882
    i64.store align=2
    i32.const 4186
    i64.const 23233057536
    i64.store align=2
    i32.const 4178
    i64.const 580643624845312
    i64.store align=2
    i32.const 4170
    i64.const 966113379536078012
    i64.store align=2
    i32.const 4162
    i64.const 2268128608256
    i64.store align=2
    i32.const 4154
    i64.const 2933813682255802142
    i64.store align=2
    i32.const 4149
    i32.const 104
    i32.store8
    i32.const 4147
    i32.const 1619
    i32.store16 align=1
    i32.const 4143
    i32.const 528
    i32.store align=1
    i32.const 4135
    i64.const 1657324662996598784
    i64.store align=1
    i32.const 4127
    i64.const 73666179549365431
    i64.store align=1
    i32.const 4119
    i64.const 63082091264
    i64.store align=1
    i32.const 4111
    i64.const 585040362733568
    i64.store align=1
    i32.const 4103
    i64.const 629378047925335870
    i64.store align=1
    i32.const 4097
    i32.const 26624
    i32.store16 align=1
    i32.const 4089
    i64.const 585038970224644
    i64.store align=1
    i32.const 4081
    i64.const -5242752916212062208
    i64.store align=1
    i32.const 4073
    i64.const 5205500362772
    i64.store align=1
    i32.const 4065
    i64.const -5260204364606253741
    i64.store align=1
    i32.const 4057
    i64.const 20333985792
    i64.store align=1
    i32.const 4049
    i64.const 677791743922059070
    i64.store align=1
    i32.const 4044
    i32.const 104
    i32.store8
    i32.const 4038
    i32.const 310272
    i32.store align=2
    i32.const 4030
    i64.const 22776211570697
    i64.store align=2
    i32.const 4022
    i64.const -5765642163475970884
    i64.store align=2
    i32.const 4010
    i64.const 7493989780023623251
    i64.store align=2
    i32.const 4004
    i32.const 48128
    i32.store16
    i32.const 4000
    i32.const 135191
    i32.store
    i32.const 4488
    i32.const 0
    i32.store
    i32.const 4484
    i32.const 0
    i32.store
    i32.const 4492
    i32.const 0
    i32.store
    i32.const 4297
    i32.const 0
    i32.store align=1
    i32.const 4294
    i32.const 0
    i32.store16
    i32.const 4150
    i32.const 0
    i32.store align=2
    i32.const 4099
    i32.const 0
    i32.store align=1
    i32.const 4045
    i32.const 0
    i32.store align=1
    i32.const 4042
    i32.const 0
    i32.store16
    i32.const 4018
    i32.const 0
    i32.store align=2
    i32.const 4006
    i32.const 0
    i32.store align=2
    i32.const 4496
    i32.const 1089
    i32.store
    i32.const 4488
    local.get 1
    i32.store
    i32.const 4484
    local.get 0
    i32.store
    i32.const 4492
    local.get 2
    i32.store
    i32.const 20
    local.set 6
    i32.const 123456
    local.set 2
    i32.const 4
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      call 3
      local.set 2
      local.get 0
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      call 3
      local.set 7
      local.get 0
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      call 3
      local.set 6
    end
    local.get 5
    block (result i32)  ;; label = @1
      global.get 0
      i32.const 560
      i32.sub
      local.tee 4
      global.set 0
      local.get 4
      local.get 7
      i32.store offset=552
      local.get 4
      local.get 2
      i32.store offset=556
      local.get 4
      local.get 6
      i32.store offset=548
      local.get 4
      local.get 4
      i32.const 548
      i32.add
      i32.store offset=8
      local.get 4
      local.get 4
      i32.const 552
      i32.add
      i32.store offset=4
      local.get 4
      local.get 4
      i32.const 556
      i32.add
      i32.store
      local.get 4
      i32.const 16
      i32.add
      local.set 0
      i32.const 4000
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
                                          local.get 3
                                          i32.load8_u
                                          local.tee 1
                                          i32.const 160
                                          i32.le_u
                                          if  ;; label = @20
                                            local.get 1
                                            i32.const 6
                                            i32.sub
                                            br_table 1 (;@19;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 8 (;@12;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 4 (;@16;) 18 (;@2;) 11 (;@9;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 7 (;@13;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 6 (;@14;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 16 (;@4;) 18 (;@2;) 3 (;@17;) 2 (;@18;)
                                          end
                                          block  ;; label = @20
                                            local.get 1
                                            i32.const 175
                                            i32.sub
                                            br_table 14 (;@6;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 13 (;@7;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 10 (;@10;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 12 (;@8;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 15 (;@5;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 18 (;@2;) 5 (;@15;) 0 (;@20;)
                                          end
                                          local.get 1
                                          i32.const 161
                                          i32.eq
                                          br_if 8 (;@11;)
                                          local.get 1
                                          i32.const 252
                                          i32.ne
                                          br_if 17 (;@2;)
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
                                        i32.rem_s
                                        i32.store
                                        local.get 3
                                        i32.const 1
                                        i32.add
                                        local.set 3
                                        local.get 1
                                        local.set 0
                                        br 16 (;@2;)
                                      end
                                      local.get 1
                                      i32.const 104
                                      i32.ne
                                      br_if 15 (;@2;)
                                      local.get 0
                                      local.get 3
                                      i32.load offset=1
                                      i32.store offset=16
                                      br 14 (;@3;)
                                    end
                                    local.get 0
                                    i32.const 16
                                    i32.sub
                                    local.tee 1
                                    local.get 0
                                    i32.load
                                    local.get 1
                                    i32.load
                                    i32.gt_s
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
                                  i32.const 0
                                  local.get 0
                                  i32.load
                                  i32.sub
                                  i32.store
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  local.set 3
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
                                i32.div_s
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
                              i32.const 16
                              i32.sub
                              i32.load
                              local.get 0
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
                              br 11 (;@2;)
                            end
                            local.get 0
                            i32.load
                            local.set 3
                            local.get 4
                            i32.const 560
                            i32.add
                            global.set 0
                            local.get 3
                            br 11 (;@1;)
                          end
                          local.get 0
                          local.get 4
                          local.get 3
                          i32.load offset=1
                          i32.add
                          i32.store offset=16
                          br 8 (;@3;)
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
                        br 8 (;@2;)
                      end
                      local.get 0
                      local.get 4
                      local.get 3
                      i32.load offset=1
                      i32.add
                      i32.load align=1
                      i32.store offset=16
                      br 6 (;@3;)
                    end
                    local.get 0
                    i32.const 16
                    i32.sub
                    local.tee 1
                    local.get 1
                    i32.load
                    local.get 0
                    i32.load
                    i32.eq
                    i32.store
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 1
                    local.set 0
                    br 6 (;@2;)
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
                  br 5 (;@2;)
                end
                local.get 3
                i32.load offset=1
                local.get 3
                i32.const 1
                i32.add
                i32.add
                local.set 3
                br 4 (;@2;)
              end
              local.get 0
              i32.load
              if  ;; label = @6
                local.get 3
                i32.load offset=1
                local.get 3
                i32.const 1
                i32.add
                i32.add
                local.set 3
                local.get 0
                i32.const 16
                i32.sub
                local.set 0
                br 4 (;@2;)
              end
              local.get 3
              i32.const 5
              i32.add
              local.set 3
              local.get 0
              i32.const 16
              i32.sub
              local.set 0
              br 3 (;@2;)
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
            br 2 (;@2;)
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
          br 1 (;@2;)
        end
        local.get 3
        i32.const 5
        i32.add
        local.set 3
        local.get 0
        i32.const 16
        i32.add
        local.set 0
        br 0 (;@2;)
      end
      unreachable
    end
    i32.store offset=12
    local.get 5
    local.get 6
    i32.store offset=8
    local.get 5
    local.get 7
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
    call 8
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
          call 7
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
        call 8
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
  (func (;3;) (type 0) (param i32) (result i32)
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
  (func (;4;) (type 1) (param i32 i32 i32) (result i32)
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
            call 13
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
              call 13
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
  (func (;5;) (type 0) (param i32) (result i32)
    i32.const 0)
  (func (;6;) (type 5) (param i32 i64 i32) (result i64)
    i64.const 0)
  (func (;7;) (type 0) (param i32) (result i32)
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
  (func (;8;) (type 3) (param i32 i32 i32 i32) (result i32)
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
                                call 9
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
                                call 10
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
                                call 10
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
                                  call 11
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
                                      call 12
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
                                      call 14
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
                                  call 12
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
                                    call 14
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
                                    call 9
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
                                call 12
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
                            call 11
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
                  call 12
                  local.get 0
                  local.get 17
                  local.get 12
                  call 9
                  local.get 0
                  i32.const 48
                  local.get 4
                  local.get 5
                  local.get 6
                  i32.const 65536
                  i32.xor
                  call 12
                  local.get 0
                  i32.const 48
                  local.get 8
                  local.get 14
                  i32.const 0
                  call 12
                  local.get 0
                  local.get 10
                  local.get 14
                  call 9
                  local.get 0
                  i32.const 32
                  local.get 4
                  local.get 5
                  local.get 6
                  i32.const 8192
                  i32.xor
                  call 12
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
        i32.const 5544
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
  (func (;9;) (type 6) (param i32 i32 i32)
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
          call 7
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
  (func (;10;) (type 0) (param i32) (result i32)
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
  (func (;11;) (type 6) (param i32 i32 i32)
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
  (func (;12;) (type 7) (param i32 i32 i32 i32 i32)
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
          call 9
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
      call 9
    end
    local.get 5
    i32.const 256
    i32.add
    global.set 0)
  (func (;13;) (type 0) (param i32) (result i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 5544
    local.get 0
    i32.store
    i32.const -1)
  (func (;14;) (type 8) (param i32 i32) (result i32)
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
              i32.const 5544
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
            i32.const 5544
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
  (func (;15;) (type 4)
    i32.const 71168
    global.set 2
    i32.const 5632
    global.set 1)
  (func (;16;) (type 2) (result i32)
    global.get 0
    global.get 1
    i32.sub)
  (func (;17;) (type 2) (result i32)
    global.get 2)
  (func (;18;) (type 2) (result i32)
    global.get 1)
  (func (;19;) (type 9) (param i32)
    local.get 0
    global.set 0)
  (func (;20;) (type 0) (param i32) (result i32)
    global.get 0
    local.get 0
    i32.sub
    i32.const -16
    i32.and
    local.tee 0
    global.set 0
    local.get 0)
  (func (;21;) (type 2) (result i32)
    global.get 0)
  (func (;22;) (type 0) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 3984
      i32.load
      if  ;; label = @2
        i32.const 3984
        i32.load
        call 22
        local.set 1
      end
      i32.const 5556
      i32.load
      if  ;; label = @2
        i32.const 5556
        i32.load
        call 22
        local.get 1
        i32.or
        local.set 1
      end
      i32.const 5552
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
            call 22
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
      call_indirect (type 5)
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
  (func (;23;) (type 10) (param i32 i32)
    i32.const 5616
    i32.load
    i32.eqz
    if  ;; label = @1
      i32.const 5620
      local.get 1
      i32.store
      i32.const 5616
      local.get 0
      i32.store
    end)
  (func (;24;) (type 0) (param i32) (result i32)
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
  (table (;0;) 4 4 funcref)
  (memory (;0;) 258 32768)
  (global (;0;) (mut i32) (i32.const 71168))
  (global (;1;) (mut i32) (i32.const 0))
  (global (;2;) (mut i32) (i32.const 0))
  (global (;3;) i32 (i32.const 1024))
  (global (;4;) i32 (i32.const 3838))
  (export "memory" (memory 0))
  (export "__wasm_call_ctors" (func 1))
  (export "main" (func 2))
  (export "fflush" (func 22))
  (export "__indirect_function_table" (table 0))
  (export "strerror" (func 24))
  (export "emscripten_stack_get_end" (func 18))
  (export "emscripten_stack_get_base" (func 17))
  (export "setThrew" (func 23))
  (export "emscripten_stack_init" (func 15))
  (export "emscripten_stack_get_free" (func 16))
  (export "_emscripten_stack_restore" (func 19))
  (export "_emscripten_stack_alloc" (func 20))
  (export "emscripten_stack_get_current" (func 21))
  (export "__rodata_start" (global 3))
  (export "__rodata_end" (global 4))
  (elem (;0;) (i32.const 1) func 5 4 6)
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
  (data (;20;) (i32.const 3876) "\02\00\00\00\03\00\00\00\a8\11\00\00\00\04")
  (data (;21;) (i32.const 3900) "\01")
  (data (;22;) (i32.const 3916) "\ff\ff\ff\ff\0a")
  (data (;23;) (i32.const 3985) "\0f\00\00\d8\15"))

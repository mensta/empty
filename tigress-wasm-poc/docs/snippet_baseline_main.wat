  (func (;2;) (type 5) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    i32.const 123456
    local.set 2
    i32.const 4
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            call 3
            local.set 2
            local.get 0
            i32.const 2
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=8
            call 3
            local.set 5
            local.get 0
            i32.const 3
            i32.gt_u
            br_if 1 (;@3;)
          end
          i32.const 9
          local.get 5
          i32.const 0
          local.get 5
          i32.const 0
          i32.gt_s
          select
          local.tee 0
          local.get 0
          i32.const 9
          i32.ge_s
          select
          local.set 3
          i32.const 20
          local.set 6
          br 1 (;@2;)
        end
        i32.const 9
        local.get 5
        i32.const 0
        local.get 5
        i32.const 0
        i32.gt_s
        select
        local.tee 0
        local.get 0
        i32.const 9
        i32.ge_s
        select
        local.set 3
        local.get 2
        local.set 0
        local.get 1
        i32.load offset=12
        call 3
        local.tee 6
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
      end
      local.get 3
      i32.const 13
      i32.mul
      i32.const 5
      i32.sub
      local.set 7
      i32.const 0
      local.set 1
      local.get 2
      local.set 0
      loop  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 0
          local.get 7
          i32.add
          local.get 0
          i32.const 7
          i32.rem_s
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 0
          i32.const 1
          i32.shl
          local.get 3
          i32.sub
          local.get 0
          i32.const 3
          i32.rem_s
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 3
          local.get 1
          i32.const -1
          i32.xor
          i32.add
          local.get 0
          i32.add
        end
        local.tee 0
        i32.const 31
        i32.shr_s
        local.tee 8
        local.get 0
        i32.xor
        local.get 8
        i32.sub
        i32.const 31
        i32.mul
        i32.const 17
        i32.add
        i32.const 100003
        i32.rem_u
        local.set 0
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4
    block (result i32)  ;; label = @1
      local.get 0
      i32.const 50001
      i32.ge_s
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 1
        i32.add
        i32.div_u
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      local.get 3
      i32.mul
      i32.add
    end
    i32.store offset=12
    local.get 4
    local.get 6
    i32.store offset=8
    local.get 4
    local.get 5
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 4
    i32.store offset=12
    i32.const 0
    local.set 3
    global.get 0
    i32.const 208
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 4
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
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    i32.const 0)

; ModuleID = '/home/adrianosantos/workspaces/git/oss/honey/honey-potion/examples/hello_world/lib/src/HelloWorld.bpf.c'
source_filename = "/home/adrianosantos/workspaces/git/oss/honey/honey-potion/examples/hello_world/lib/src/HelloWorld.bpf.c"
target datalayout = "e-m:e-p:64:64-i64:64-i128:128-n32:64-S128"
target triple = "bpf"

%struct.anon = type { ptr, ptr, ptr, ptr }
%struct.anon.0 = type { ptr, ptr, ptr, ptr }
%struct.anon.1 = type { ptr, ptr, ptr, ptr }
%struct.anon.2 = type { ptr, ptr, ptr, ptr }
%struct.anon.3 = type { ptr, ptr, ptr, ptr }
%struct.anon.4 = type { ptr, ptr, ptr, ptr }
%struct.OpResult = type { %struct.Generic, i32, [150 x i8] }
%struct.Generic = type { i32, %union.ElixirValue }
%union.ElixirValue = type { i64 }

@LICENSE = dso_local global [13 x i8] c"Dual BSD/GPL\00", section "license", align 1, !dbg !0
@string_pool_map = dso_local global %struct.anon zeroinitializer, section ".maps", align 8, !dbg !143
@.str = private unnamed_addr constant [150 x i8] c"(UnexpectedBehavior) something wrong happened inside the Elixir runtime for eBPF. (can't access string pool, main function).\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 4, !dbg !19
@string_pool_index_map = dso_local global %struct.anon.0 zeroinitializer, section ".maps", align 8, !dbg !162
@.str.1 = private unnamed_addr constant [150 x i8] c"(UnexpectedBehavior) something wrong happened inside the Elixir runtime for eBPF. (can't access string pool index, main function).\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 4, !dbg !26
@.str.2 = private unnamed_addr constant [4 x i8] c"nil\00", align 1, !dbg !28
@.str.3 = private unnamed_addr constant [6 x i8] c"false\00", align 1, !dbg !33
@heap_map = dso_local global %struct.anon.1 zeroinitializer, section ".maps", align 8, !dbg !190
@.str.5 = private unnamed_addr constant [150 x i8] c"(UnexpectedBehavior) something wrong happened inside the Elixir runtime for eBPF. (can't access heap map, main function).\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 4, !dbg !43
@heap_index_map = dso_local global %struct.anon.2 zeroinitializer, section ".maps", align 8, !dbg !202
@.str.6 = private unnamed_addr constant [150 x i8] c"(UnexpectedBehavior) something wrong happened inside the Elixir runtime for eBPF. (can't access heap map index, main function).\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 4, !dbg !45
@tuple_pool_map = dso_local global %struct.anon.3 zeroinitializer, section ".maps", align 8, !dbg !170
@tuple_pool_index_map = dso_local global %struct.anon.4 zeroinitializer, section ".maps", align 8, !dbg !182
@main_func.____fmt = internal constant [12 x i8] c"Hello World\00", align 1, !dbg !47
@main_func.____fmt.7 = internal constant [7 x i8] c"** %s\0A\00", align 1, !dbg !138
@llvm.compiler.used = appending global [8 x ptr] [ptr @LICENSE, ptr @heap_index_map, ptr @heap_map, ptr @main_func, ptr @string_pool_index_map, ptr @string_pool_map, ptr @tuple_pool_index_map, ptr @tuple_pool_map], section "llvm.metadata"

; Function Attrs: nounwind
define dso_local noundef i32 @main_func(ptr nocapture readnone %0) #0 section "tracepoint/syscalls/sys_enter_write" !dbg !49 {
  %2 = alloca %struct.OpResult, align 8, !DIAssignID !235
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(), metadata !235, metadata ptr %2, metadata !DIExpression()), !dbg !236
  %3 = alloca i32, align 4, !DIAssignID !237
  call void @llvm.dbg.assign(metadata i1 undef, metadata !114, metadata !DIExpression(), metadata !237, metadata ptr %3, metadata !DIExpression()), !dbg !236
  tail call void @llvm.dbg.value(metadata ptr poison, metadata !73, metadata !DIExpression()), !dbg !236
  call void @llvm.lifetime.start.p0(i64 176, ptr nonnull %2) #6, !dbg !238
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(176) %2, i8 0, i64 176, i1 false), !dbg !239, !DIAssignID !240
  call void @llvm.dbg.assign(metadata i8 0, metadata !84, metadata !DIExpression(), metadata !240, metadata ptr %2, metadata !DIExpression()), !dbg !236
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #6, !dbg !241
  store i32 0, ptr %3, align 4, !dbg !242, !tbaa !243, !DIAssignID !247
  call void @llvm.dbg.assign(metadata i32 0, metadata !114, metadata !DIExpression(), metadata !247, metadata ptr %3, metadata !DIExpression()), !dbg !236
  %4 = call ptr inttoptr (i64 1 to ptr)(ptr noundef nonnull @string_pool_map, ptr noundef nonnull %3) #6, !dbg !248
  tail call void @llvm.dbg.value(metadata ptr %4, metadata !115, metadata !DIExpression()), !dbg !236
  %5 = icmp eq ptr %4, null, !dbg !249
  br i1 %5, label %6, label %9, !dbg !251

6:                                                ; preds = %1
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false), !dbg !252
  %7 = getelementptr inbounds i8, ptr %2, i64 16, !dbg !254
  store i32 1, ptr %7, align 8, !dbg !254, !tbaa.struct !255, !DIAssignID !257
  %8 = getelementptr inbounds i8, ptr %2, i64 20, !dbg !254
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(150) %8, ptr noundef nonnull align 4 dereferenceable(150) @.str, i64 150, i1 false), !dbg !254, !tbaa.struct !258, !DIAssignID !259
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 0, 128), metadata !260, metadata ptr %2, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i32 1, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 128, 32), metadata !257, metadata ptr %7, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 160, 1200), metadata !259, metadata ptr %8, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 1360, 48), metadata !261, metadata ptr %2, metadata !DIExpression(DW_OP_plus_uconst, 170)), !dbg !236
  br label %43, !dbg !262

9:                                                ; preds = %1
  %10 = call ptr inttoptr (i64 1 to ptr)(ptr noundef nonnull @string_pool_index_map, ptr noundef nonnull %3) #6, !dbg !263
  tail call void @llvm.dbg.value(metadata ptr %10, metadata !120, metadata !DIExpression()), !dbg !236
  %11 = icmp eq ptr %10, null, !dbg !264
  br i1 %11, label %12, label %15, !dbg !266

12:                                               ; preds = %9
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false), !dbg !267
  %13 = getelementptr inbounds i8, ptr %2, i64 16, !dbg !269
  store i32 1, ptr %13, align 8, !dbg !269, !tbaa.struct !255, !DIAssignID !270
  %14 = getelementptr inbounds i8, ptr %2, i64 20, !dbg !269
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(150) %14, ptr noundef nonnull align 4 dereferenceable(150) @.str.1, i64 150, i1 false), !dbg !269, !tbaa.struct !258, !DIAssignID !271
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 0, 128), metadata !272, metadata ptr %2, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i32 1, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 128, 32), metadata !270, metadata ptr %13, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 160, 1200), metadata !271, metadata ptr %14, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 1360, 48), metadata !273, metadata ptr %2, metadata !DIExpression(DW_OP_plus_uconst, 170)), !dbg !236
  br label %43, !dbg !274

15:                                               ; preds = %9
  store i32 0, ptr %10, align 4, !dbg !275, !tbaa !243
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %4, ptr noundef nonnull align 1 dereferenceable(3) @.str.2, i64 3, i1 false), !dbg !276
  %16 = getelementptr inbounds i8, ptr %4, i64 3, !dbg !277
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(5) %16, ptr noundef nonnull align 1 dereferenceable(5) @.str.3, i64 5, i1 false), !dbg !278
  %17 = getelementptr inbounds i8, ptr %4, i64 8, !dbg !279
  store i32 1702195828, ptr %17, align 1, !dbg !280
  %18 = call ptr inttoptr (i64 1 to ptr)(ptr noundef nonnull @heap_map, ptr noundef nonnull %3) #6, !dbg !281
  tail call void @llvm.dbg.value(metadata ptr %18, metadata !122, metadata !DIExpression()), !dbg !236
  %19 = icmp eq ptr %18, null, !dbg !282
  br i1 %19, label %20, label %23, !dbg !284

20:                                               ; preds = %15
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false), !dbg !285
  %21 = getelementptr inbounds i8, ptr %2, i64 16, !dbg !287
  store i32 1, ptr %21, align 8, !dbg !287, !tbaa.struct !255, !DIAssignID !288
  %22 = getelementptr inbounds i8, ptr %2, i64 20, !dbg !287
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(150) %22, ptr noundef nonnull align 4 dereferenceable(150) @.str.5, i64 150, i1 false), !dbg !287, !tbaa.struct !258, !DIAssignID !289
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 0, 128), metadata !290, metadata ptr %2, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i32 1, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 128, 32), metadata !288, metadata ptr %21, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 160, 1200), metadata !289, metadata ptr %22, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 1360, 48), metadata !291, metadata ptr %2, metadata !DIExpression(DW_OP_plus_uconst, 170)), !dbg !236
  br label %43, !dbg !292

23:                                               ; preds = %15
  %24 = call ptr inttoptr (i64 1 to ptr)(ptr noundef nonnull @heap_index_map, ptr noundef nonnull %3) #6, !dbg !293
  tail call void @llvm.dbg.value(metadata ptr %24, metadata !127, metadata !DIExpression()), !dbg !236
  %25 = icmp eq ptr %24, null, !dbg !294
  br i1 %25, label %26, label %29, !dbg !296

26:                                               ; preds = %23
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false), !dbg !297
  %27 = getelementptr inbounds i8, ptr %2, i64 16, !dbg !299
  store i32 1, ptr %27, align 8, !dbg !299, !tbaa.struct !255, !DIAssignID !300
  %28 = getelementptr inbounds i8, ptr %2, i64 20, !dbg !299
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(150) %28, ptr noundef nonnull align 4 dereferenceable(150) @.str.6, i64 150, i1 false), !dbg !299, !tbaa.struct !258, !DIAssignID !301
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 0, 128), metadata !302, metadata ptr %2, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i32 1, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 128, 32), metadata !300, metadata ptr %27, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 160, 1200), metadata !301, metadata ptr %28, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 1360, 48), metadata !303, metadata ptr %2, metadata !DIExpression(DW_OP_plus_uconst, 170)), !dbg !236
  br label %43, !dbg !304

29:                                               ; preds = %23
  store i32 0, ptr %24, align 4, !dbg !305, !tbaa !243
  %30 = call ptr inttoptr (i64 1 to ptr)(ptr noundef nonnull @tuple_pool_map, ptr noundef nonnull %3) #6, !dbg !306
  tail call void @llvm.dbg.value(metadata ptr %30, metadata !128, metadata !DIExpression()), !dbg !236
  %31 = icmp eq ptr %30, null, !dbg !307
  br i1 %31, label %32, label %35, !dbg !309

32:                                               ; preds = %29
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false), !dbg !310
  %33 = getelementptr inbounds i8, ptr %2, i64 16, !dbg !312
  store i32 1, ptr %33, align 8, !dbg !312, !tbaa.struct !255, !DIAssignID !313
  %34 = getelementptr inbounds i8, ptr %2, i64 20, !dbg !312
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(150) %34, ptr noundef nonnull align 4 dereferenceable(150) @.str, i64 150, i1 false), !dbg !312, !tbaa.struct !258, !DIAssignID !314
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 0, 128), metadata !315, metadata ptr %2, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i32 1, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 128, 32), metadata !313, metadata ptr %33, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 160, 1200), metadata !314, metadata ptr %34, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 1360, 48), metadata !316, metadata ptr %2, metadata !DIExpression(DW_OP_plus_uconst, 170)), !dbg !236
  br label %43, !dbg !317

35:                                               ; preds = %29
  %36 = call ptr inttoptr (i64 1 to ptr)(ptr noundef nonnull @tuple_pool_index_map, ptr noundef nonnull %3) #6, !dbg !318
  tail call void @llvm.dbg.value(metadata ptr %36, metadata !131, metadata !DIExpression()), !dbg !236
  %37 = icmp eq ptr %36, null, !dbg !319
  br i1 %37, label %38, label %41, !dbg !321

38:                                               ; preds = %35
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false), !dbg !322
  %39 = getelementptr inbounds i8, ptr %2, i64 16, !dbg !324
  store i32 1, ptr %39, align 8, !dbg !324, !tbaa.struct !255, !DIAssignID !325
  %40 = getelementptr inbounds i8, ptr %2, i64 20, !dbg !324
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(150) %40, ptr noundef nonnull align 4 dereferenceable(150) @.str.1, i64 150, i1 false), !dbg !324, !tbaa.struct !258, !DIAssignID !326
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 0, 128), metadata !327, metadata ptr %2, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i32 1, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 128, 32), metadata !325, metadata ptr %39, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 160, 1200), metadata !326, metadata ptr %40, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.assign(metadata i1 undef, metadata !84, metadata !DIExpression(DW_OP_LLVM_fragment, 1360, 48), metadata !328, metadata ptr %2, metadata !DIExpression(DW_OP_plus_uconst, 170)), !dbg !236
  br label %43, !dbg !329

41:                                               ; preds = %35
  store i32 0, ptr %36, align 4, !dbg !330, !tbaa !243
  tail call void @llvm.dbg.value(metadata i64 poison, metadata !132, metadata !DIExpression(DW_OP_LLVM_fragment, 0, 64)), !dbg !236
  tail call void @llvm.dbg.value(metadata i64 8589934592, metadata !132, metadata !DIExpression(DW_OP_LLVM_fragment, 64, 64)), !dbg !236
  %42 = call i64 (ptr, i32, ...) inttoptr (i64 6 to ptr)(ptr noundef nonnull @main_func.____fmt, i32 noundef 12, i64 noundef 8589934592) #6, !dbg !331
  tail call void @llvm.dbg.value(metadata i32 0, metadata !133, metadata !DIExpression()), !dbg !236
  br label %46, !dbg !333

43:                                               ; preds = %38, %32, %26, %20, %12, %6
  call void @llvm.dbg.label(metadata !134), !dbg !334
  %44 = getelementptr inbounds %struct.OpResult, ptr %2, i64 0, i32 2, !dbg !335
  %45 = call i64 (ptr, i32, ...) inttoptr (i64 6 to ptr)(ptr noundef nonnull @main_func.____fmt.7, i32 noundef 7, ptr noundef nonnull %44) #6, !dbg !335
  br label %46, !dbg !337

46:                                               ; preds = %43, %41
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #6, !dbg !338
  call void @llvm.lifetime.end.p0(i64 176, ptr nonnull %2) #6, !dbg !338
  ret i32 0, !dbg !338
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.label(metadata) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.assign(metadata, metadata, metadata, metadata, metadata, metadata) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #5

attributes #0 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!229, !230, !231, !232, !233}
!llvm.ident = !{!234}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "LICENSE", scope: !2, file: !21, line: 27, type: !226, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !18, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/home/adrianosantos/workspaces/git/oss/honey/honey-potion/examples/hello_world/lib/src/HelloWorld.bpf.c", directory: "/home/adrianosantos/workspaces/git/oss/honey/honey-potion/examples/hello_world", checksumkind: CSK_MD5, checksum: "250cb08bb2ba92591dc8590ed4fe64f2")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "Type", file: !6, line: 40, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "_build/dev/lib/honey/priv/c_boilerplates/runtime_generic.bpf.h", directory: "/home/adrianosantos/workspaces/git/oss/honey/honey-potion/examples/hello_world", checksumkind: CSK_MD5, checksum: "5909da53d5dff54416a176cb54def0a4")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12, !13, !14, !15, !16, !17}
!9 = !DIEnumerator(name: "INVALID_TYPE", value: 0)
!10 = !DIEnumerator(name: "PATTERN_M", value: 1)
!11 = !DIEnumerator(name: "INTEGER", value: 2)
!12 = !DIEnumerator(name: "DOUBLE", value: 3)
!13 = !DIEnumerator(name: "STRING", value: 4)
!14 = !DIEnumerator(name: "ATOM", value: 5)
!15 = !DIEnumerator(name: "TUPLE", value: 6)
!16 = !DIEnumerator(name: "LIST", value: 7)
!17 = !DIEnumerator(name: "STRUCT", value: 8)
!18 = !{!0, !19, !26, !28, !33, !38, !43, !45, !47, !138, !143, !162, !170, !182, !190, !202, !210, !219}
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !21, line: 44, type: !22, isLocal: true, isDefinition: true)
!21 = !DIFile(filename: "lib/src/HelloWorld.bpf.c", directory: "/home/adrianosantos/workspaces/git/oss/honey/honey-potion/examples/hello_world", checksumkind: CSK_MD5, checksum: "250cb08bb2ba92591dc8590ed4fe64f2")
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 1200, elements: !24)
!23 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!24 = !{!25}
!25 = !DISubrange(count: 150)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !21, line: 51, type: !22, isLocal: true, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !21, line: 56, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 32, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 4)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !21, line: 57, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 48, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 6)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(scope: null, file: !21, line: 58, type: !40, isLocal: true, isDefinition: true)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 40, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 5)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(scope: null, file: !21, line: 63, type: !22, isLocal: true, isDefinition: true)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(scope: null, file: !21, line: 70, type: !22, isLocal: true, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "____fmt", scope: !49, file: !21, line: 93, type: !135, isLocal: true, isDefinition: true)
!49 = distinct !DISubprogram(name: "main_func", scope: !21, file: !21, line: 32, type: !50, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !72)
!50 = !DISubroutineType(types: !51)
!51 = !{!52, !53}
!52 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 64)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "syscalls_enter_write_args", file: !21, line: 25, baseType: !55)
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "syscalls_enter_write_args", file: !21, line: 11, size: 256, elements: !56)
!56 = !{!57, !59, !61, !62, !63, !64, !65, !68}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "common_type", scope: !55, file: !21, line: 17, baseType: !58, size: 16)
!58 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "common_flags", scope: !55, file: !21, line: 18, baseType: !60, size: 8, offset: 16)
!60 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "common_preempt_count", scope: !55, file: !21, line: 19, baseType: !60, size: 8, offset: 24)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "common_pid", scope: !55, file: !21, line: 20, baseType: !52, size: 32, offset: 32)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "__syscall_nr", scope: !55, file: !21, line: 21, baseType: !52, size: 32, offset: 64)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "fd", scope: !55, file: !21, line: 22, baseType: !7, size: 32, offset: 96)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !55, file: !21, line: 23, baseType: !66, size: 64, offset: 128)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!67 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !23)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !55, file: !21, line: 24, baseType: !69, size: 64, offset: 192)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !70, line: 18, baseType: !71)
!70 = !DIFile(filename: "/usr/lib/llvm-18/lib/clang/18/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!71 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!72 = !{!73, !74, !82, !83, !84, !114, !115, !120, !122, !127, !128, !131, !132, !133, !134}
!73 = !DILocalVariable(name: "ctx_arg", arg: 1, scope: !49, file: !21, line: 32, type: !53)
!74 = !DILocalVariable(name: "str_param1", scope: !49, file: !21, line: 34, type: !75)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "StrFormatSpec", file: !6, line: 93, baseType: !76)
!76 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StrFormatSpec", file: !6, line: 90, size: 16, elements: !77)
!77 = !{!78}
!78 = !DIDerivedType(tag: DW_TAG_member, name: "spec", scope: !76, file: !6, line: 92, baseType: !79, size: 16)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 16, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 2)
!82 = !DILocalVariable(name: "str_param2", scope: !49, file: !21, line: 35, type: !75)
!83 = !DILocalVariable(name: "str_param3", scope: !49, file: !21, line: 36, type: !75)
!84 = !DILocalVariable(name: "op_result", scope: !49, file: !21, line: 38, type: !85)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "OpResult", file: !6, line: 88, baseType: !86)
!86 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OpResult", file: !6, line: 83, size: 1408, elements: !87)
!87 = !{!88, !112, !113}
!88 = !DIDerivedType(tag: DW_TAG_member, name: "result_var", scope: !86, file: !6, line: 85, baseType: !89, size: 128)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "Generic", file: !6, line: 81, baseType: !90)
!90 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Generic", file: !6, line: 77, size: 128, elements: !91)
!91 = !{!92, !94}
!92 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !90, file: !6, line: 79, baseType: !93, size: 32)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "Type", file: !6, line: 51, baseType: !5)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !90, file: !6, line: 80, baseType: !95, size: 64, offset: 64)
!95 = !DIDerivedType(tag: DW_TAG_typedef, name: "ElixirValue", file: !6, line: 75, baseType: !96)
!96 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "ElixirValue", file: !6, line: 70, size: 64, elements: !97)
!97 = !{!98, !100, !106}
!98 = !DIDerivedType(tag: DW_TAG_member, name: "integer", scope: !96, file: !6, line: 72, baseType: !99, size: 64)
!99 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "tuple", scope: !96, file: !6, line: 73, baseType: !101, size: 64)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "Tuple", file: !6, line: 57, baseType: !102)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Tuple", file: !6, line: 53, size: 64, elements: !103)
!103 = !{!104, !105}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !102, file: !6, line: 55, baseType: !52, size: 32)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !102, file: !6, line: 56, baseType: !52, size: 32, offset: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "string", scope: !96, file: !6, line: 74, baseType: !107, size: 64)
!107 = !DIDerivedType(tag: DW_TAG_typedef, name: "String", file: !6, line: 63, baseType: !108)
!108 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "String", file: !6, line: 59, size: 64, elements: !109)
!109 = !{!110, !111}
!110 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !108, file: !6, line: 61, baseType: !52, size: 32)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !108, file: !6, line: 62, baseType: !52, size: 32, offset: 32)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "exception", scope: !86, file: !6, line: 86, baseType: !52, size: 32, offset: 128)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "exception_msg", scope: !86, file: !6, line: 87, baseType: !22, size: 1200, offset: 160)
!114 = !DILocalVariable(name: "zero", scope: !49, file: !21, line: 40, type: !52)
!115 = !DILocalVariable(name: "string_pool", scope: !49, file: !21, line: 41, type: !116)
!116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 64)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 4000, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 500)
!120 = !DILocalVariable(name: "string_pool_index", scope: !49, file: !21, line: 48, type: !121)
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!122 = !DILocalVariable(name: "heap", scope: !49, file: !21, line: 60, type: !123)
!123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 64)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !89, size: 12800, elements: !125)
!125 = !{!126}
!126 = !DISubrange(count: 100)
!127 = !DILocalVariable(name: "heap_index", scope: !49, file: !21, line: 67, type: !121)
!128 = !DILocalVariable(name: "tuple_pool", scope: !49, file: !21, line: 75, type: !129)
!129 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !130, size: 64)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 16000, elements: !118)
!131 = !DILocalVariable(name: "tuple_pool_index", scope: !49, file: !21, line: 82, type: !121)
!132 = !DILocalVariable(name: "helper_var_964", scope: !49, file: !21, line: 92, type: !89)
!133 = !DILocalVariable(name: "helper_var_996", scope: !49, file: !21, line: 94, type: !52)
!134 = !DILabel(scope: !49, name: "CATCH", file: !21, line: 99)
!135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 96, elements: !136)
!136 = !{!137}
!137 = !DISubrange(count: 12)
!138 = !DIGlobalVariableExpression(var: !139, expr: !DIExpression())
!139 = distinct !DIGlobalVariable(name: "____fmt", scope: !49, file: !21, line: 100, type: !140, isLocal: true, isDefinition: true)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 56, elements: !141)
!141 = !{!142}
!142 = !DISubrange(count: 7)
!143 = !DIGlobalVariableExpression(var: !144, expr: !DIExpression())
!144 = distinct !DIGlobalVariable(name: "string_pool_map", scope: !2, file: !145, line: 19, type: !146, isLocal: false, isDefinition: true)
!145 = !DIFile(filename: "_build/dev/lib/honey/priv/c_boilerplates/runtime_structures.bpf.h", directory: "/home/adrianosantos/workspaces/git/oss/honey/honey-potion/examples/hello_world", checksumkind: CSK_MD5, checksum: "c2bd38c05cd37ff863c88000051eef3c")
!146 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !145, line: 13, size: 256, elements: !147)
!147 = !{!148, !151, !156, !159}
!148 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !146, file: !145, line: 15, baseType: !149, size: 64)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 64)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 192, elements: !36)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "max_entries", scope: !146, file: !145, line: 16, baseType: !152, size: 64, offset: 64)
!152 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !153, size: 64)
!153 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 32, elements: !154)
!154 = !{!155}
!155 = !DISubrange(count: 1)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "key_size", scope: !146, file: !145, line: 17, baseType: !157, size: 64, offset: 128)
!157 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 64)
!158 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 128, elements: !31)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "value_size", scope: !146, file: !145, line: 18, baseType: !160, size: 64, offset: 192)
!160 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !161, size: 64)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 16000, elements: !118)
!162 = !DIGlobalVariableExpression(var: !163, expr: !DIExpression())
!163 = distinct !DIGlobalVariable(name: "string_pool_index_map", scope: !2, file: !145, line: 27, type: !164, isLocal: false, isDefinition: true)
!164 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !145, line: 21, size: 256, elements: !165)
!165 = !{!166, !167, !168, !169}
!166 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !164, file: !145, line: 23, baseType: !149, size: 64)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "max_entries", scope: !164, file: !145, line: 24, baseType: !152, size: 64, offset: 64)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "key_size", scope: !164, file: !145, line: 25, baseType: !157, size: 64, offset: 128)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "value_size", scope: !164, file: !145, line: 26, baseType: !157, size: 64, offset: 192)
!170 = !DIGlobalVariableExpression(var: !171, expr: !DIExpression())
!171 = distinct !DIGlobalVariable(name: "tuple_pool_map", scope: !2, file: !145, line: 36, type: !172, isLocal: false, isDefinition: true)
!172 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !145, line: 30, size: 256, elements: !173)
!173 = !{!174, !175, !176, !177}
!174 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !172, file: !145, line: 32, baseType: !149, size: 64)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "max_entries", scope: !172, file: !145, line: 33, baseType: !152, size: 64, offset: 64)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "key_size", scope: !172, file: !145, line: 34, baseType: !157, size: 64, offset: 128)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "value_size", scope: !172, file: !145, line: 35, baseType: !178, size: 64, offset: 192)
!178 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !179, size: 64)
!179 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 64000, elements: !180)
!180 = !{!181}
!181 = !DISubrange(count: 2000)
!182 = !DIGlobalVariableExpression(var: !183, expr: !DIExpression())
!183 = distinct !DIGlobalVariable(name: "tuple_pool_index_map", scope: !2, file: !145, line: 44, type: !184, isLocal: false, isDefinition: true)
!184 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !145, line: 38, size: 256, elements: !185)
!185 = !{!186, !187, !188, !189}
!186 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !184, file: !145, line: 40, baseType: !149, size: 64)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "max_entries", scope: !184, file: !145, line: 41, baseType: !152, size: 64, offset: 64)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "key_size", scope: !184, file: !145, line: 42, baseType: !157, size: 64, offset: 128)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "value_size", scope: !184, file: !145, line: 43, baseType: !157, size: 64, offset: 192)
!190 = !DIGlobalVariableExpression(var: !191, expr: !DIExpression())
!191 = distinct !DIGlobalVariable(name: "heap_map", scope: !2, file: !145, line: 53, type: !192, isLocal: false, isDefinition: true)
!192 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !145, line: 47, size: 256, elements: !193)
!193 = !{!194, !195, !196, !197}
!194 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !192, file: !145, line: 49, baseType: !149, size: 64)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "max_entries", scope: !192, file: !145, line: 50, baseType: !152, size: 64, offset: 64)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "key_size", scope: !192, file: !145, line: 51, baseType: !157, size: 64, offset: 128)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "value_size", scope: !192, file: !145, line: 52, baseType: !198, size: 64, offset: 192)
!198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !199, size: 64)
!199 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 51200, elements: !200)
!200 = !{!201}
!201 = !DISubrange(count: 1600)
!202 = !DIGlobalVariableExpression(var: !203, expr: !DIExpression())
!203 = distinct !DIGlobalVariable(name: "heap_index_map", scope: !2, file: !145, line: 61, type: !204, isLocal: false, isDefinition: true)
!204 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !145, line: 55, size: 256, elements: !205)
!205 = !{!206, !207, !208, !209}
!206 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !204, file: !145, line: 57, baseType: !149, size: 64)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "max_entries", scope: !204, file: !145, line: 58, baseType: !152, size: 64, offset: 64)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "key_size", scope: !204, file: !145, line: 59, baseType: !157, size: 64, offset: 128)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "value_size", scope: !204, file: !145, line: 60, baseType: !157, size: 64, offset: 192)
!210 = !DIGlobalVariableExpression(var: !211, expr: !DIExpression(DW_OP_constu, 1, DW_OP_stack_value))
!211 = distinct !DIGlobalVariable(name: "bpf_map_lookup_elem", scope: !2, file: !212, line: 56, type: !213, isLocal: true, isDefinition: true)
!212 = !DIFile(filename: "/usr/include/bpf/bpf_helper_defs.h", directory: "", checksumkind: CSK_MD5, checksum: "09cfcd7169c24bec448f30582e8c6db9")
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !214, size: 64)
!214 = !DISubroutineType(types: !215)
!215 = !{!216, !216, !217}
!216 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!217 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !218, size: 64)
!218 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!219 = !DIGlobalVariableExpression(var: !220, expr: !DIExpression(DW_OP_constu, 6, DW_OP_stack_value))
!220 = distinct !DIGlobalVariable(name: "bpf_trace_printk", scope: !2, file: !212, line: 177, type: !221, isLocal: true, isDefinition: true)
!221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !222, size: 64)
!222 = !DISubroutineType(types: !223)
!223 = !{!99, !66, !224, null}
!224 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u32", file: !225, line: 27, baseType: !7)
!225 = !DIFile(filename: "/usr/include/asm-generic/int-ll64.h", directory: "", checksumkind: CSK_MD5, checksum: "b810f270733e106319b67ef512c6246e")
!226 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 104, elements: !227)
!227 = !{!228}
!228 = !DISubrange(count: 13)
!229 = !{i32 7, !"Dwarf Version", i32 5}
!230 = !{i32 2, !"Debug Info Version", i32 3}
!231 = !{i32 1, !"wchar_size", i32 4}
!232 = !{i32 7, !"frame-pointer", i32 2}
!233 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!234 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!235 = distinct !DIAssignID()
!236 = !DILocation(line: 0, scope: !49)
!237 = distinct !DIAssignID()
!238 = !DILocation(line: 38, column: 1, scope: !49)
!239 = !DILocation(line: 38, column: 10, scope: !49)
!240 = distinct !DIAssignID()
!241 = !DILocation(line: 40, column: 1, scope: !49)
!242 = !DILocation(line: 40, column: 5, scope: !49)
!243 = !{!244, !244, i64 0}
!244 = !{!"int", !245, i64 0}
!245 = !{!"omnipotent char", !246, i64 0}
!246 = !{!"Simple C/C++ TBAA"}
!247 = distinct !DIAssignID()
!248 = !DILocation(line: 41, column: 40, scope: !49)
!249 = !DILocation(line: 42, column: 6, scope: !250)
!250 = distinct !DILexicalBlock(scope: !49, file: !21, line: 42, column: 5)
!251 = !DILocation(line: 42, column: 5, scope: !49)
!252 = !DILocation(line: 44, column: 25, scope: !253)
!253 = distinct !DILexicalBlock(scope: !250, file: !21, line: 43, column: 1)
!254 = !DILocation(line: 44, column: 15, scope: !253)
!255 = !{i64 0, i64 4, !243, i64 4, i64 150, !256}
!256 = !{!245, !245, i64 0}
!257 = distinct !DIAssignID()
!258 = !{i64 0, i64 150, !256}
!259 = distinct !DIAssignID()
!260 = distinct !DIAssignID()
!261 = distinct !DIAssignID()
!262 = !DILocation(line: 45, column: 3, scope: !253)
!263 = !DILocation(line: 48, column: 31, scope: !49)
!264 = !DILocation(line: 49, column: 6, scope: !265)
!265 = distinct !DILexicalBlock(scope: !49, file: !21, line: 49, column: 5)
!266 = !DILocation(line: 49, column: 5, scope: !49)
!267 = !DILocation(line: 51, column: 25, scope: !268)
!268 = distinct !DILexicalBlock(scope: !265, file: !21, line: 50, column: 1)
!269 = !DILocation(line: 51, column: 15, scope: !268)
!270 = distinct !DIAssignID()
!271 = distinct !DIAssignID()
!272 = distinct !DIAssignID()
!273 = distinct !DIAssignID()
!274 = !DILocation(line: 52, column: 3, scope: !268)
!275 = !DILocation(line: 54, column: 20, scope: !49)
!276 = !DILocation(line: 56, column: 1, scope: !49)
!277 = !DILocation(line: 57, column: 31, scope: !49)
!278 = !DILocation(line: 57, column: 1, scope: !49)
!279 = !DILocation(line: 58, column: 35, scope: !49)
!280 = !DILocation(line: 58, column: 1, scope: !49)
!281 = !DILocation(line: 60, column: 29, scope: !49)
!282 = !DILocation(line: 61, column: 6, scope: !283)
!283 = distinct !DILexicalBlock(scope: !49, file: !21, line: 61, column: 5)
!284 = !DILocation(line: 61, column: 5, scope: !49)
!285 = !DILocation(line: 63, column: 25, scope: !286)
!286 = distinct !DILexicalBlock(scope: !283, file: !21, line: 62, column: 1)
!287 = !DILocation(line: 63, column: 15, scope: !286)
!288 = distinct !DIAssignID()
!289 = distinct !DIAssignID()
!290 = distinct !DIAssignID()
!291 = distinct !DIAssignID()
!292 = !DILocation(line: 64, column: 3, scope: !286)
!293 = !DILocation(line: 67, column: 24, scope: !49)
!294 = !DILocation(line: 68, column: 6, scope: !295)
!295 = distinct !DILexicalBlock(scope: !49, file: !21, line: 68, column: 5)
!296 = !DILocation(line: 68, column: 5, scope: !49)
!297 = !DILocation(line: 70, column: 25, scope: !298)
!298 = distinct !DILexicalBlock(scope: !295, file: !21, line: 69, column: 1)
!299 = !DILocation(line: 70, column: 15, scope: !298)
!300 = distinct !DIAssignID()
!301 = distinct !DIAssignID()
!302 = distinct !DIAssignID()
!303 = distinct !DIAssignID()
!304 = !DILocation(line: 71, column: 3, scope: !298)
!305 = !DILocation(line: 73, column: 13, scope: !49)
!306 = !DILocation(line: 75, column: 43, scope: !49)
!307 = !DILocation(line: 76, column: 6, scope: !308)
!308 = distinct !DILexicalBlock(scope: !49, file: !21, line: 76, column: 5)
!309 = !DILocation(line: 76, column: 5, scope: !49)
!310 = !DILocation(line: 78, column: 25, scope: !311)
!311 = distinct !DILexicalBlock(scope: !308, file: !21, line: 77, column: 1)
!312 = !DILocation(line: 78, column: 15, scope: !311)
!313 = distinct !DIAssignID()
!314 = distinct !DIAssignID()
!315 = distinct !DIAssignID()
!316 = distinct !DIAssignID()
!317 = !DILocation(line: 79, column: 3, scope: !311)
!318 = !DILocation(line: 82, column: 30, scope: !49)
!319 = !DILocation(line: 83, column: 6, scope: !320)
!320 = distinct !DILexicalBlock(scope: !49, file: !21, line: 83, column: 5)
!321 = !DILocation(line: 83, column: 5, scope: !49)
!322 = !DILocation(line: 85, column: 25, scope: !323)
!323 = distinct !DILexicalBlock(scope: !320, file: !21, line: 84, column: 1)
!324 = !DILocation(line: 85, column: 15, scope: !323)
!325 = distinct !DIAssignID()
!326 = distinct !DIAssignID()
!327 = distinct !DIAssignID()
!328 = distinct !DIAssignID()
!329 = !DILocation(line: 86, column: 3, scope: !323)
!330 = !DILocation(line: 88, column: 19, scope: !49)
!331 = !DILocation(line: 93, column: 1, scope: !332)
!332 = distinct !DILexicalBlock(scope: !49, file: !21, line: 93, column: 1)
!333 = !DILocation(line: 98, column: 1, scope: !49)
!334 = !DILocation(line: 99, column: 1, scope: !49)
!335 = !DILocation(line: 100, column: 3, scope: !336)
!336 = distinct !DILexicalBlock(scope: !49, file: !21, line: 100, column: 3)
!337 = !DILocation(line: 101, column: 3, scope: !49)
!338 = !DILocation(line: 103, column: 1, scope: !49)

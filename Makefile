parser.out: lex.yy.o y.tab.o ass6_23CS10024_23CS10024_translator.o ass6_23CS10024_23CS10024_target_translator.o
	g++ lex.yy.o y.tab.o ass6_23CS10024_23CS10024_translator.o ass6_23CS10024_23CS10024_target_translator.o -lfl -o parser.out

ass6_23CS10024_23CS10024_target_translator.o: ass6_23CS10024_23CS10024_target_translator.cxx ass6_23CS10024_23CS10024_translator.h
	g++ -c ass6_23CS10024_23CS10024_target_translator.cxx

ass6_23CS10024_23CS10024_translator.o: ass6_23CS10024_23CS10024_translator.cxx ass6_23CS10024_23CS10024_translator.h
	g++ -c ass6_23CS10024_23CS10024_translator.cxx

lex.yy.o: lex.yy.c
	g++ -c lex.yy.c

y.tab.o: y.tab.c
	g++ -c y.tab.c
	# g++ -c -D_DEBUG_H y.tab.c

lex.yy.c: ass6_23CS10024_23CS10024.l y.tab.h ass6_23CS10024_23CS10024_translator.h
	flex ass6_23CS10024_23CS10024.l

y.tab.c y.tab.h: ass6_23CS10024_23CS10024.y
	bison -dty --report=all ass6_23CS10024_23CS10024.y

libass2_23CS10024.a: ass2_23CS10024.o
	ar -rcs libass2_23CS10024.a ass2_23CS10024.o

ass2_23CS10024.o: ass2_23CS10024.c myl.h
	gcc -c ass2_23CS10024.c

clean_intermediate:
	@echo "\nCleaning up intermediate files\n"
	rm -rf libass2_23CS10024.a ass2_23CS10024.o parser.out ass6_23CS10024_23CS10024_translator.o ass6_23CS10024_23CS10024_target_translator.o lex.yy.* y.tab.* y.output test*

clean_output:
	@echo "\nCleaning up assembly files\n"
	rm -rf ass6_23CS10024_23CS10024_test1.s ass6_23CS10024_23CS10024_test2.s ass6_23CS10024_23CS10024_test3.s ass6_23CS10024_23CS10024_test4.s ass6_23CS10024_23CS10024_test5.s ass6_23CS10024_23CS10024_test6.s ass6_23CS10024_23CS10024_test7.s

	@echo "\nCleaning up output files\n"
	rm -rf ass6_23CS10024_23CS10024_quads1.out ass6_23CS10024_23CS10024_quads2.out ass6_23CS10024_23CS10024_quads3.out ass6_23CS10024_23CS10024_quads4.out ass6_23CS10024_23CS10024_quads5.out ass6_23CS10024_23CS10024_quads6.out ass6_23CS10024_23CS10024_quads7.out

clean: clean_intermediate clean_output

test: parser.out libass2_23CS10024.a
	@echo "Generating assembly files\n"
	./parser.out ass6_23CS10024_23CS10024_test1 > ass6_23CS10024_23CS10024_quads1.out
	./parser.out ass6_23CS10024_23CS10024_test2 > ass6_23CS10024_23CS10024_quads2.out
	./parser.out ass6_23CS10024_23CS10024_test3 > ass6_23CS10024_23CS10024_quads3.out
	./parser.out ass6_23CS10024_23CS10024_test4 > ass6_23CS10024_23CS10024_quads4.out
	./parser.out ass6_23CS10024_23CS10024_test5 > ass6_23CS10024_23CS10024_quads5.out
	./parser.out ass6_23CS10024_23CS10024_test6 > ass6_23CS10024_23CS10024_quads6.out
	./parser.out ass6_23CS10024_23CS10024_test7 > ass6_23CS10024_23CS10024_quads7.out

	@echo "Compiling assembly files\n"
	gcc ass6_23CS10024_23CS10024_test1.s -L. -lass2_23CS10024 -no-pie -o test1
	gcc ass6_23CS10024_23CS10024_test2.s -L. -lass2_23CS10024 -no-pie -o test2
	gcc ass6_23CS10024_23CS10024_test3.s -L. -lass2_23CS10024 -no-pie -o test3
	gcc ass6_23CS10024_23CS10024_test4.s -L. -lass2_23CS10024 -no-pie -o test4
	gcc ass6_23CS10024_23CS10024_test5.s -L. -lass2_23CS10024 -no-pie -o test5
	gcc ass6_23CS10024_23CS10024_test6.s -L. -lass2_23CS10024 -no-pie -o test6
	gcc ass6_23CS10024_23CS10024_test7.s -L. -lass2_23CS10024 -no-pie -o test7

	@echo "Binaries generated. Run using ./test<num>\n\n"

	@echo "Running test1:\n"
	@./test1

	@echo "Running test2:\n"
	@./test2

	@echo "Running test3:\n"
	@./test3

	@echo "Running test4:\n"
	@./test4

	@echo "Running test5:\n"
	@./test5

	@echo "Running test6:\n"
	@./test6

	@echo "Running test7:\n"
	@./test7

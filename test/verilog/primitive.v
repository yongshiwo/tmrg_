primitive abqn (q,a,b,n);
  // tmrg do_not_touch
  output q;
  input a, b, n;
  reg q;
  table
    0 (01) ? : ? : 0;
    0 *    ? : 0 : 0;
    1 (01) ? : ? : 1;
    1 *    ? : 1 : 1;
    ? (1?) ? : ? : -;
    ? (?0) ? : ? : -;
    * ?    ? : ? : -;
    ? ?    * : ? : x;
  endtable
endprimitive

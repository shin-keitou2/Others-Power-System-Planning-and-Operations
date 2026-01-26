#include <stdio.h>
#include <stdlib.h>
#include <float.h>
#include <math.h>

extern __declspec(dllexport) void init_(double*);
extern __declspec(dllexport) void dyna_(double*);

static double xx[3]={0.0, 0.0, 0.0}; //init_, dyna_共通で使うグローバル変数

void init_(double *xi) //初期化計算用関数
{
	int i; // 作業用
	double dt, krk, inp[10], out[10];
	double P1, P2, P3, P4, P5;
	
  //入力信号のセット
	dt = xi[0]; // 積分刻み幅
	krk = xi[1]; // 積分ステップ
  P1=xi[2]; //ユーザ指定パラメタP1
  P2=xi[3]; //ユーザ指定パラメタP2
  P3=xi[4]; //ユーザ指定パラメタP3
  P4=xi[5]; //ユーザ指定パラメタP4
  P5=xi[6]; //ユーザ指定パラメタP5
	for (i = 0; i < 10; i++)
	{
		inp[i] = xi[7 + i];		// 入力信号1～10
	}

	xx[0] = 0.0;		// 積分器出力値の初期値保存
  xx[1] = 0.0;		// 積分器入力値の初期値保存
  xx[2] = 0.0;		// 積分器入力値の初期値保存

	out[0] = xx[0];			// 出力信号1
	out[1] = P1*inp[0]+P2*inp[1];			// 出力信号2
	out[2] = 0;		// 出力信号3
	out[3] = 0;		// 出力信号4
	out[4] = 0;		// 出力信号5
	out[5] = 0;		// 出力信号6
	out[6] = 0;		// 出力信号7
	out[7] = 0;		// 出力信号8
	out[8] = 0;		// 出力信号9
	out[9] = 0;		// 出力信号10

	//出力信号のセット
	for (i = 0; i < 10; i++)
	{
		xi[17 + i] = out[i];		// 出力信号1～10
	}
}

void dyna_(double *xi) //動特性計算用関数
{
	int i; // 作業用
	double dt, krk, inp[10], out[10];	
	double P1, P2, P3, P4, P5, ry, beta;

	//入力信号のセット
	dt = xi[0]; // 積分刻み幅
	krk = xi[1]; // 積分ステップ
  P1=xi[2]; //ユーザ指定パラメタP1
  P2=xi[3]; //ユーザ指定パラメタP2
  P3=xi[4]; //ユーザ指定パラメタP3
  P4=xi[5]; //ユーザ指定パラメタP4
  P5=xi[6]; //ユーザ指定パラメタP5
	for (i = 0; i < 10; i++)
	{
		inp[i] = xi[7 + i];		// 入力信号1～10
	}

	beta = 1.0-1.0/sqrt(2.0);			//2次のRunge-Kutta法の重み付けβ

  ry = xx[0];			// 1時刻前の積分器出力値

  if (krk < 1.5)			//→krk=1;積分回数が1回目のとき
  {
    ry += beta*dt*xx[1];   // 積分（1段目）
    xx[0] = ry;		// 積分器出力値（t+βΔt）の保存
    xx[2] = inp[0];   // 積分器入力値（t+βΔt）の保存
  }
  else			          //→krk=2;積分回数が2回目のとき
  {
    ry += -1.0*dt*xx[1] + (2-beta)*dt*xx[2];	 // 積分（2段目）
    xx[0] = ry;		// 積分器出力値（t+Δt）の保存
    xx[1] = inp[0];		// 積分器入力値（t+Δt）の保存
  }

	out[0] = ry;			// 出力信号1
	out[1] = P1*inp[0]+P2*inp[1];			// 出力信号2
	out[2] = 0;		// 出力信号3
	out[3] = 0;		// 出力信号4
	out[4] = 0;		// 出力信号5
	out[5] = 0;		// 出力信号6
	out[6] = 0;		// 出力信号7
	out[7] = 0;		// 出力信号8
	out[8] = 0;		// 出力信号9
	out[9] = 0;		// 出力信号10

	//出力信号のセット
	for (i = 0; i < 10; i++)	
	{
		xi[17 + i] = out[i];		// 出力信号1～10
	}
}



Message-ID: <444B388B.6040806@gmx.net>
From: Jens Maurer <Jens.Maurer@gmx.net>
MIME-Version: 1.0
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <1145636040.21176.4.camel@grayson>
In-Reply-To: <1145636040.21176.4.camel@grayson>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 23 01:21:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@ubuntu.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
> On Thu, 2006-04-20 at 20:35 +0200, Pieter Palmers wrote:
> 
>>The title says it all I guess.
>>
>>replaces anu modulo operator that is called after an increment-by-one by 
>>a branch based equivalent. This compiles into more efficient code on x86.
> 
> How much more efficient? Do you have some assembly or numbers to prove
> that this is the case? 


Here is my test code:


int mod8000(int x)
{
   return (x + 1) % 8000;
}

int modn(int x, int n)
{
   return (x + 1) % n;
}

int branch_modn(int x, int n)
{
   ++x;
   if (x >= n)
     x = 0;
   return x;
}


Here is the assembly (with gcc -O2 -march=pentium3):

mod8000:
         pushl   %ebp
         movl    $274877907, %edx
         movl    %esp, %ebp
         pushl   %ebx
         movl    8(%ebp), %ebx
         incl    %ebx
         movl    %ebx, %eax
         movl    %ebx, %ecx
         imull   %edx
         sarl    $31, %ecx
         sarl    $9, %edx
         subl    %ecx, %edx
         imull   $8000, %edx, %edx
         subl    %edx, %ebx
         movl    %ebx, %eax
         popl    %ebx
         popl    %ebp
         ret

modn:
         pushl   %ebp
         movl    %esp, %ebp
         movl    8(%ebp), %eax
         incl    %eax
         cltd
         idivl   12(%ebp)
         popl    %ebp
         movl    %edx, %eax
         ret

branch_modn:
         pushl   %ebp
         movl    $0, %edx
         movl    %esp, %ebp
         movl    8(%ebp), %eax
         incl    %eax
         cmpl    12(%ebp), %eax
         popl    %ebp
         cmovge  %edx, %eax
         ret

On my Pentium3 850 MHz, I get 30 million calls per second to
mod8000, 15 million calls per second to modn and 60 million
calls per second to branch_modn.

Note that branch_modn has slightly different semantics:
If we start with an input value larger than the modulus,
we silently reduce it to 0.   But that shouldn't be a
problem in our case.

Jens Maurer





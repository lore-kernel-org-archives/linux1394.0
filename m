Date: Sat, 8 Mar 2008 20:58:59 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: use bitwise and to get reg in handle_registers
In-Reply-To: <47D2DBFC.9090505@s5r6.in-berlin.de>
Message-ID: <tkrat.7f2c5a7b72305c40@s5r6.in-berlin.de>
References: <200803081318.58076.jwilson@redhat.com>
	<47D2DBFC.9090505@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> Jarod Wilson wrote:
>> -	int reg = offset - CSR_REGISTER_BASE;
>> +	int reg = offset & ~CSR_REGISTER_BASE;
> 
> Isn't the former easier to read?

Well, it generates a slightly smaller fw-transaction.o file for 32bit
CPUs (32 bytes smaller on i686, firewire-core.ko stays the same though).

I think I'll take the patch if nobody protests. :-)

Assembler on i686:

 firewire/fw-transaction.s |   45 ++++++++++++++------------------------
 1 file changed, 17 insertions(+), 28 deletions(-)

--- drivers/firewire/fw-transaction.s.orig
+++ drivers/firewire/fw-transaction.s
@@ -1488,18 +1488,16 @@
 handle_registers:
 	pushl	%ebp	#
 	pushl	%edi	#
+	movl	%edx, %edi	# request, request
 	pushl	%esi	#
-	movl	%edx, %esi	# request, request
 	pushl	%ebx	#
 	movl	%eax, %ebx	# card, card
-	subl	$4, %esp	#,
-	movl	40(%esp), %eax	# offset, offset
-	movl	48(%esp), %edi	# payload,
-	leal	268435456(%eax), %ebp	#, D.20597
-	addl	$268434944, %eax	#, tmp74
+	movl	36(%esp), %esi	# offset, reg
+	movl	44(%esp), %ebp	# payload, payload
+	movl	48(%esp), %edx	# length, length
+	andl	$268435455, %esi	#, reg
+	leal	-512(%esi), %eax	#, tmp74
 	cmpl	$40, %eax	#, tmp74
-	movl	%edi, (%esp)	#, payload
-	movl	52(%esp), %edi	# length, length
 	ja	.L184	#,
 	jmp	*.L187(,%eax,4)	#
 	.section	.rodata
@@ -1550,10 +1548,9 @@
 	.text
 .L184:
 	movl	$7, %ecx	#,
-.L197:
+.L198:
 	movl	%ebx, %eax	# card, card
-	movl	%esi, %edx	# request, request
-	popl	%ebx	#
+	movl	%edi, %edx	# request, request
 	popl	%ebx	#
 	popl	%esi	#
 	popl	%edi	#
[...and some more uninteresting changes...]


On x86-64:

 firewire/fw-transaction.s |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- drivers/firewire/fw-transaction.s.orig
+++ drivers/firewire/fw-transaction.s
@@ -1112,11 +1112,11 @@
 	pushq	%rbx	#
 	movq	%rdi, %rbx	# card, card
 	subq	$8, %rsp	#,
-	movq	56(%rsp), %rax	# offset, offset
-	movq	64(%rsp), %r12	# payload, payload
+	movl	56(%rsp), %r12d	# offset, reg
+	movq	64(%rsp), %r13	# payload, payload
 	movq	72(%rsp), %rsi	# length, length
-	leal	268435456(%rax), %r13d	#, D.20671
-	addl	$268434944, %eax	#, tmp74
+	andl	$268435455, %r12d	#, reg
+	leal	-512(%r12), %eax	#, tmp74
 	cmpl	$40, %eax	#, tmp74
 	ja	.L168	#,
 	movl	%eax, %ecx	#,
[...and some more uninteresting changes...]
-- 
Stefan Richter
-=====-==--- --== -=---
http://arcgraph.de/sr/





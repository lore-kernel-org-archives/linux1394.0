Message-ID: <3FFC9482.9010005@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: a userspace ioctl dilemna
References: <1073511349.8161.21.camel@kino.dennedy.org>	 <20040107214213.GA22832@codepoet.org>	 <1073514031.8155.50.camel@kino.dennedy.org>	 <20040107222641.GA23648@codepoet.org>  <3FFC8BF5.3080602@bitplanet.net> <1073516686.8157.74.camel@kino.dennedy.org>
In-Reply-To: <1073516686.8157.74.camel@kino.dennedy.org>
Content-Type: multipart/mixed;
 boundary="------------090607060705070807020800"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  7 15:23:00 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: andersen@codepoet.org, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------090607060705070807020800
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable

Dan Dennedy wrote:
> On Wed, 2004-01-07 at 17:45, Kristian H=F8gsberg wrote:
>=20
>>Erik Andersen wrote:
>>
>>>On Wed Jan 07, 2004 at 05:20:31PM -0500, Dan Dennedy wrote:
>>>
>>>
>>>>On Wed, 2004-01-07 at 16:42, Erik Andersen wrote:
>>>>
>>>>
>>>>>On Wed Jan 07, 2004 at 04:35:50PM -0500, Dan Dennedy wrote:
>>>>>
>>>>>
>>>>>>I have moved the popular userspace applications to the new ioctl sche=
me
>>>>>>since 2.6.0 is out and it is backwards compatible to 2.4.21 except for
>>>>>>one situation. Due to a type check in some distributed <asm/ioctl.h>,
>>>>>>the signature on VIDEO1394_TALK_QUEUE_BUFFER changed from
>>>>>>
>>>>>>#define VIDEO1394_TALK_QUEUE_BUFFER 	\
>>>>>>	_IOW ('#', 0x16, sizeof (struct video1394_wait) + \
>>>>>>		sizeof (struct video1394_queue_variable))
>>>>>>
>>>>>>in kernels 2.4.21 and 2.4.22, to
>>>>>>
>>>>>>#define VIDEO1394_TALK_QUEUE_BUFFER 	\
>>>>>>	_IOW ('#', 0x16, size_t)
>>>>>>
>>>>>>in kernels 2.6.0 (and 2.4.23?)
>>>>>>
>>>>>>Does anyone know of a workaround to make this change compatible betwe=
en
>>>>>>the two iterations, or if at all?
>>>>>
>>>>>#undef _IOW then include either the 2.4.x definition of _IOW and
>>>>>the 2.4.x definition of VIDEO1394_TALK_QUEUE_BUFFER, or include
>>>>>the 2.6.x definition of _IOW and the 2.6.x definition of
>>>>>VIDEO1394_TALK_QUEUE_BUFFER.
>>>>
>>>>This does not work. As I dig into this deeper and understand the
>>>>problem, I understand now the macros compute a numeric identifier for
>>>>the ioctl call. So, basically, the numeric id has changed between
>>>>versions and I am screwed
>>>
>>>
>>>Umm, nope.  The numeric id for VIDEO1394_TALK_QUEUE_BUFFER is
>>>constant in both cases.  The only thing that has changed is the
>>>wrapper macros, which in 2.6.x add additional sanity checks for
>>>ensuring you are passing in the right sort of stuff.
>>>
>>>Please do spend a moment and carefully unwind the macros for
>>>yourself if you don't believe me.
>>>
>>>Or look at the asm.
>>
>>Yeah, and the size_t that's there in 2.6 yields the same IOCTL value as t=
he
>>
>>#define VIDEO1394_TALK_QUEUE_BUFFER 	\
>>	_IOW ('#', 0x16, sizeof (struct video1394_wait) + \
>>		sizeof (struct video1394_queue_variable))
>>
>>version, since sizeof(size_t) =3D=3D sizeof(sizeof(struct {...})).  But i=
f=20
>>you're concerned about binary compatibility, the other IOCTL changes=20
>>will give a new IOCTL numbers, and thus break binary compatibility.
>=20
>=20
> I understand sizeof(sizeof+sizeof) =3D=3D sizeof(size_t).
> But what other IOCTL changes are you referring to?

I was just confused about what kind of incompatibility your were=20
referring to, since all the IOCTL values have changed... they used to be=20
defined as an enum, the new _IOW based values are quite different, so=20
the binary compatibility is lost anyway (ie. you can't run a video1394=20
compiled for 2.4.20 on 2.4.42 or 2.6.0).

> Everything else is working okay (video1394 reception, dv1394) except
> this.
>=20
> I tried what Erik described:
>=20
> extern unsigned int __invalid_size_argument_for_IOC;
> #ifndef _IOC_TYPECHECK
> #define _IOC_TYPECHECK(t) \
>         ((sizeof(t) =3D=3D sizeof(t[1]) && \
>           sizeof(t) < (1 << _IOC_SIZEBITS)) ? \
>           sizeof(t) : __invalid_size_argument_for_IOC)
> #endif
> #undef _IOW
> #define _IOW(type,nr,size) _IOC(_IOC_WRITE,(type),(nr),(_IOC_TYPECHECK(si=
ze)))
>=20
> followed by the 2.6.0 definition of VIDEO1394_TALK_QUEUE_BUFFER, and it
> does not work.

I just looked at the VIDEO1394_TALK_QUEUE_BUFFER code and it only really=20
needs to use the struct video1394_queue_variable of the two structs.=20
The attached (untested) patch make this more clear, and if the binary=20
compatibility issue is not relevant, I think this is the best solution.

Kristian




--------------090607060705070807020800
Content-Type: text/plain;
 name="hep"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="hep"

Index: ieee1394-ioctl.h
===================================================================
--- ieee1394-ioctl.h	(revision 1085)
+++ ieee1394-ioctl.h	(working copy)
@@ -60,13 +60,8 @@
 	_IOWR('#', 0x14, struct video1394_mmap)
 #define VIDEO1394_IOC_UNTALK_CHANNEL		\
 	_IOW ('#', 0x15, int)
-/*
- * This one is broken: it really wanted
- * "sizeof (struct video1394_wait) + sizeof (struct video1394_queue_variable)"
- * but got just a "size_t"
- */
 #define VIDEO1394_IOC_TALK_QUEUE_BUFFER 	\
-	_IOW ('#', 0x16, size_t)
+	_IOW ('#', 0x16, struct video1394_queue_variable)
 #define VIDEO1394_IOC_TALK_WAIT_BUFFER		\
 	_IOW ('#', 0x17, struct video1394_wait)
 #define VIDEO1394_IOC_LISTEN_POLL_BUFFER	\
Index: video1394.c
===================================================================
--- video1394.c	(revision 1085)
+++ video1394.c	(working copy)
@@ -986,20 +986,18 @@
 	}
 	case VIDEO1394_IOC_TALK_QUEUE_BUFFER:
 	{
-		struct video1394_wait v;
 		struct video1394_queue_variable qv;
 		struct dma_iso_ctx *d;
 
-		qv.packet_sizes = NULL;
-
-		if (copy_from_user(&v, (void *)arg, sizeof(v)))
+		if (copy_from_user(&qv, (void *)arg, sizeof(qv)))
 			return -EFAULT;
 
-		d = find_ctx(&ctx->context_list, OHCI_ISO_TRANSMIT, v.channel);
+		d = find_ctx(&ctx->context_list,
+			     OHCI_ISO_TRANSMIT, qv.channel);
 
-		if ((v.buffer<0) || (v.buffer>d->num_desc)) {
+		if ((qv.buffer<0) || (qv.buffer>d->num_desc)) {
 			PRINT(KERN_ERR, ohci->id, 
-			      "Buffer %d out of range",v.buffer);
+			      "Buffer %d out of range",qv.buffer);
 			return -EFAULT;
 		}
 		
@@ -1021,12 +1019,14 @@
 
 			qv.packet_sizes = psizes;
 		}
+		else
+			qv.packet_sizes = NULL;
 
 		spin_lock_irqsave(&d->lock,flags);
 
-		if (d->buffer_status[v.buffer]!=VIDEO1394_BUFFER_FREE) {
+		if (d->buffer_status[qv.buffer]!=VIDEO1394_BUFFER_FREE) {
 			PRINT(KERN_ERR, ohci->id, 
-			      "Buffer %d is already used",v.buffer);
+			      "Buffer %d is already used",qv.buffer);
 			spin_unlock_irqrestore(&d->lock,flags);
 			if (qv.packet_sizes)
 				kfree(qv.packet_sizes);
@@ -1035,25 +1035,25 @@
 		
 		if (d->flags & VIDEO1394_VARIABLE_PACKET_SIZE) {
 			initialize_dma_it_prg_var_packet_queue(
-				d, v.buffer, qv.packet_sizes,
+				d, qv.buffer, qv.packet_sizes,
 				ohci);
 		}
 
-		d->buffer_status[v.buffer]=VIDEO1394_BUFFER_QUEUED;
+		d->buffer_status[qv.buffer]=VIDEO1394_BUFFER_QUEUED;
 
 		if (d->last_buffer >= 0) {
 			d->it_prg[d->last_buffer]
 				[ d->last_used_cmd[d->last_buffer] ].end.branchAddress = 
-					cpu_to_le32((dma_prog_region_offset_to_bus(&d->prg_reg[v.buffer],
+					cpu_to_le32((dma_prog_region_offset_to_bus(&d->prg_reg[qv.buffer],
 						0) & 0xfffffff0) | 0x3);
 
 			d->it_prg[d->last_buffer]
 				[ d->last_used_cmd[d->last_buffer] ].begin.branchAddress =
-					cpu_to_le32((dma_prog_region_offset_to_bus(&d->prg_reg[v.buffer],
+					cpu_to_le32((dma_prog_region_offset_to_bus(&d->prg_reg[qv.buffer],
 						0) & 0xfffffff0) | 0x3);
-			d->next_buffer[d->last_buffer] = v.buffer;
+			d->next_buffer[d->last_buffer] = qv.buffer;
 		}
-		d->last_buffer = v.buffer;
+		d->last_buffer = qv.buffer;
 		d->next_buffer[d->last_buffer] = -1;
 
 		d->it_prg[d->last_buffer][d->last_used_cmd[d->last_buffer]].end.branchAddress = 0;
@@ -1068,7 +1068,7 @@
 
 			/* Tell the controller where the first program is */
 			reg_write(ohci, d->cmdPtr,
-				dma_prog_region_offset_to_bus(&d->prg_reg[v.buffer], 0) | 0x3);
+				dma_prog_region_offset_to_bus(&d->prg_reg[qv.buffer], 0) | 0x3);
 
 			/* Run IT context */
 			reg_write(ohci, d->ctrlSet, 0x8000);

--------------090607060705070807020800--




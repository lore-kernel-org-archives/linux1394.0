MIME-Version: 1.0
In-Reply-To: <CAKvWF8GJvj6UbdV1-MyzHbEzwzxG44Vr1LN6YtLoU-28O7Qf=A@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein> <20130621083053.638adc2b@stein>
	<CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>
	<CAMpL_JGDdSipAignOToOKNdzKD1kzT_GATTPUZqTke7ssREdXQ@mail.gmail.com>
	<CAMpL_JE2KKkVm+ECVwmBXUGO=BuiEvqJKbRxi6pDBA_xMshrfg@mail.gmail.com>
	<20130707092614.0476691d@stein>
	<CAMpL_JE0iZ2ZfBEG45XPdzS=dgBsUF_ERxEYiJ111KX-W7LZxw@mail.gmail.com>
	<20130716151644.2989163c@stein> <51E556E9.20204@ladisch.de>
	<51E5AB59.1030107@ladisch.de>
	<CAKvWF8GJvj6UbdV1-MyzHbEzwzxG44Vr1LN6YtLoU-28O7Qf=A@mail.gmail.com>
Date: Wed, 17 Jul 2013 17:47:35 +0200
Message-ID: <CAMpL_JGLZV_Mw_bd_raJq-72duk4GaFUd1aiAMdB_dhSYAjCNQ@mail.gmail.com>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
From: Josep Bosch <jep250@gmail.com>
Content-Type: multipart/alternative; boundary=047d7bd767202fff0704e1b70364
List-Id: <linux1394-devel.lists.sf.net>
To: Stepan Salenikovich <stepan.salenikovich@gmail.com>
Cc: David Moore <david.moore@gmail.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>, linux1394-devel@lists.sf.net

--047d7bd767202fff0704e1b70364
Content-Type: text/plain; charset=ISO-8859-1

Hi,

I've tried the patch as well and it's solves the problem :D. Thank you very
much.
So is there any further step you need to try?


2013/7/16 Stepan Salenikovich <stepan.salenikovich@gmail.com>

> Ok, I just gave it a try and this patch fixes the issue.
>
> -stepan
>
>
> On Tue, Jul 16, 2013 at 4:21 PM, Clemens Ladisch <clemens@ladisch.de>wrote:
>
>> I wrote:
>> > [...]
>> > This is definitely the problem; libdc1394 assumes that every iso
>> > interrupt event corresponds to an interrupt packet.
>> >
>> > This is a regression; we must use the old behaviour by default.
>> > However, we should be able to use the cdev ABI version as a switch.
>> >
>> > I'll write a patch ...
>>
>> Josep, Stepan, please try this patch, if possible:
>>
>> ---
>>  include/linux/firewire.h     |    1 +
>>  drivers/firewire/core-cdev.c |    3 +++
>>  drivers/firewire/ohci.c      |   10 ++++++++--
>>  3 files changed, 12 insertions(+), 2 deletions(-)
>>
>> --- a/include/linux/firewire.h
>> +++ b/include/linux/firewire.h
>> @@ -442,5 +442,6 @@ struct fw_iso_context {
>>         int type;
>>         int channel;
>>         int speed;
>> +       bool drop_overflow_headers;
>>         size_t header_size;
>>         union {
>> --- a/drivers/firewire/core-cdev.c
>> +++ b/drivers/firewire/core-cdev.c
>> @@ -54,6 +54,7 @@
>>  #define FW_CDEV_KERNEL_VERSION                 5
>>  #define FW_CDEV_VERSION_EVENT_REQUEST2         4
>>  #define FW_CDEV_VERSION_ALLOCATE_REGION_END    4
>> +#define FW_CDEV_VERSION_AUTO_FLUSH_ISO_OVERFLOW        5
>>
>>  struct client {
>>         u32 version;
>> @@ -1005,6 +1006,8 @@ static int ioctl_create_iso_context(struct client
>> *client, union ioctl_arg *arg)
>>                         a->channel, a->speed, a->header_size, cb, client);
>>         if (IS_ERR(context))
>>                 return PTR_ERR(context);
>> +       if (client->version < FW_CDEV_VERSION_AUTO_FLUSH_ISO_OVERFLOW)
>> +               context->drop_overflow_headers = true;
>>
>>         /* We only support one context at this time. */
>>         spin_lock_irq(&client->lock);
>> --- a/drivers/firewire/ohci.c
>> +++ b/drivers/firewire/ohci.c
>> @@ -2800,8 +2800,11 @@ static void copy_iso_headers(struct iso_context
>> *ctx, const u32 *dma_hdr)
>>  {
>>         u32 *ctx_hdr;
>>
>> -       if (ctx->header_length + ctx->base.header_size > PAGE_SIZE)
>> +       if (ctx->header_length + ctx->base.header_size > PAGE_SIZE) {
>> +               if (ctx->base.drop_overflow_headers)
>> +                       return;
>>                 flush_iso_completions(ctx);
>> +       }
>>
>>         ctx_hdr = ctx->header + ctx->header_length;
>>         ctx->last_timestamp = (u16)le32_to_cpu((__force
>> __le32)dma_hdr[0]);
>> @@ -2966,8 +2969,11 @@ static int handle_it_packet(struct context
>> *context,
>>         if (ctx->base.auto_dma_sync)
>>                 sync_it_packet_for_cpu(context, d);
>>
>> -       if (ctx->header_length + 4 > PAGE_SIZE)
>> +       if (ctx->header_length + 4 > PAGE_SIZE) {
>> +               if (ctx->base.drop_overflow_headers)
>> +                       return 1;
>>                 flush_iso_completions(ctx);
>> +       }
>>
>>         ctx_hdr = ctx->header + ctx->header_length;
>>         ctx->last_timestamp = le16_to_cpu(last->res_count);
>>
>
>

--047d7bd767202fff0704e1b70364
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<div dir=3D"ltr">Hi,<br><br>I&#39;ve tried the patch as well and it&#39;s s=
olves the problem :D. Thank you very much.<br>So is there any further step =
you need to try?<br><div class=3D"gmail_extra"><br><br><div class=3D"gmail_=
quote">
2013/7/16 Stepan Salenikovich <span dir=3D"ltr">&lt;<a href=3D"mailto:stepa=
n.salenikovich@gmail.com" target=3D"_blank">stepan.salenikovich@gmail.com=
</a>&gt;</span><br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">
<div dir=3D"ltr">Ok, I just gave it a try and this patch fixes the issue.<s=
pan class=3D"HOEnZb"><font color=3D"#888888"><div><br>
<div>-stepan</div></div></font></span></div><div class=3D"HOEnZb"><div clas=
s=3D"h5"><div class=3D"gmail_extra"><br><br><div class=3D"gmail_quote">On T=
ue, Jul 16, 2013 at 4:21 PM, Clemens Ladisch <span dir=3D"ltr">&lt;<a href=
=3D"mailto:clemens@ladisch.de" target=3D"_blank">clemens@ladisch.de</a>&gt;=
</span> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">I wrote:<br>
&gt; [...]<br>
&gt; This is definitely the problem; libdc1394 assumes that every iso<br>
&gt; interrupt event corresponds to an interrupt packet.<br>
&gt;<br>
&gt; This is a regression; we must use the old behaviour by default.<br>
&gt; However, we should be able to use the cdev ABI version as a switch.<br>
&gt;<br>
&gt; I&#39;ll write a patch ...<br>
<br>
Josep, Stepan, please try this patch, if possible:<br>
<br>
---<br>
=A0include/linux/firewire.h =A0 =A0 | =A0 =A01 +<br>
=A0drivers/firewire/core-cdev.c | =A0 =A03 +++<br>
=A0drivers/firewire/ohci.c =A0 =A0 =A0| =A0 10 ++++++++--<br>
=A03 files changed, 12 insertions(+), 2 deletions(-)<br>
<br>
--- a/include/linux/firewire.h<br>
+++ b/include/linux/firewire.h<br>
@@ -442,5 +442,6 @@ struct fw_iso_context {<br>
=A0 =A0 =A0 =A0 int type;<br>
=A0 =A0 =A0 =A0 int channel;<br>
=A0 =A0 =A0 =A0 int speed;<br>
+ =A0 =A0 =A0 bool drop_overflow_headers;<br>
=A0 =A0 =A0 =A0 size_t header_size;<br>
=A0 =A0 =A0 =A0 union {<br>
--- a/drivers/firewire/core-cdev.c<br>
+++ b/drivers/firewire/core-cdev.c<br>
@@ -54,6 +54,7 @@<br>
=A0#define FW_CDEV_KERNEL_VERSION =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 5<br>
=A0#define FW_CDEV_VERSION_EVENT_REQUEST2 =A0 =A0 =A0 =A0 4<br>
=A0#define FW_CDEV_VERSION_ALLOCATE_REGION_END =A0 =A04<br>
+#define FW_CDEV_VERSION_AUTO_FLUSH_ISO_OVERFLOW =A0 =A0 =A0 =A05<br>
<br>
=A0struct client {<br>
=A0 =A0 =A0 =A0 u32 version;<br>
@@ -1005,6 +1006,8 @@ static int ioctl_create_iso_context(struct client *cl=
ient, union ioctl_arg *arg)<br>
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 a-&gt;channel, a-&gt;speed,=
 a-&gt;header_size, cb, client);<br>
=A0 =A0 =A0 =A0 if (IS_ERR(context))<br>
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return PTR_ERR(context);<br>
+ =A0 =A0 =A0 if (client-&gt;version &lt; FW_CDEV_VERSION_AUTO_FLUSH_ISO_OV=
ERFLOW)<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 context-&gt;drop_overflow_headers =3D true;<b=
r>
<br>
=A0 =A0 =A0 =A0 /* We only support one context at this time. */<br>
=A0 =A0 =A0 =A0 spin_lock_irq(&amp;client-&gt;lock);<br>
--- a/drivers/firewire/ohci.c<br>
+++ b/drivers/firewire/ohci.c<br>
@@ -2800,8 +2800,11 @@ static void copy_iso_headers(struct iso_context *ctx=
, const u32 *dma_hdr)<br>
=A0{<br>
=A0 =A0 =A0 =A0 u32 *ctx_hdr;<br>
<br>
- =A0 =A0 =A0 if (ctx-&gt;header_length + ctx-&gt;base.header_size &gt; PAG=
E_SIZE)<br>
+ =A0 =A0 =A0 if (ctx-&gt;header_length + ctx-&gt;base.header_size &gt; PAG=
E_SIZE) {<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ctx-&gt;base.drop_overflow_headers)<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return;<br>
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 flush_iso_completions(ctx);<br>
+ =A0 =A0 =A0 }<br>
<br>
=A0 =A0 =A0 =A0 ctx_hdr =3D ctx-&gt;header + ctx-&gt;header_length;<br>
=A0 =A0 =A0 =A0 ctx-&gt;last_timestamp =3D (u16)le32_to_cpu((__force __le32=
)dma_hdr[0]);<br>
@@ -2966,8 +2969,11 @@ static int handle_it_packet(struct context *context,=
<br>
=A0 =A0 =A0 =A0 if (ctx-&gt;base.auto_dma_sync)<br>
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 sync_it_packet_for_cpu(context, d);<br>
<br>
- =A0 =A0 =A0 if (ctx-&gt;header_length + 4 &gt; PAGE_SIZE)<br>
+ =A0 =A0 =A0 if (ctx-&gt;header_length + 4 &gt; PAGE_SIZE) {<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ctx-&gt;base.drop_overflow_headers)<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return 1;<br>
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 flush_iso_completions(ctx);<br>
+ =A0 =A0 =A0 }<br>
<br>
=A0 =A0 =A0 =A0 ctx_hdr =3D ctx-&gt;header + ctx-&gt;header_length;<br>
=A0 =A0 =A0 =A0 ctx-&gt;last_timestamp =3D le16_to_cpu(last-&gt;res_count);=
<br>
</blockquote></div><br></div>
</div></div></blockquote></div><br></div></div>

--047d7bd767202fff0704e1b70364--


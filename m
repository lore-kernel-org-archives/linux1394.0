MIME-Version: 1.0
References: <1617433116-5930-1-git-send-email-zheyuma97@gmail.com>
 <CAHk-=wh+sw_cYnL2XyuhknOpOh1jEPURg-W=jS2CyW2=ud+zog@mail.gmail.com>
In-Reply-To: <CAHk-=wh+sw_cYnL2XyuhknOpOh1jEPURg-W=jS2CyW2=ud+zog@mail.gmail.com>
From: =?UTF-8?B?6ams5ZOy5a6H?= <zheyuma97@gmail.com>
Date: Sun, 4 Apr 2021 15:02:43 +0800
Message-ID: <CAMhUBjnoJpP7HHzgs_sW_zEEWYXa_-Gm_8L8hvH2-NAoE0ZvpA@mail.gmail.com>
Subject: Re: [PATCH] firewire: nosy: Fix a use-after-free bug in nosy_ioctl()
Content-Type: multipart/alternative; boundary="000000000000a0f03a05bf202bdb"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linuxfoundation.org>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Security Officers <security@kernel.org>, Greg Kroah-Hartman <greg@kroah.com>

--000000000000a0f03a05bf202bdb
Content-Type: text/plain; charset="UTF-8"

>
>     --- a/drivers/firewire/nosy.c
>     +++ b/drivers/firewire/nosy.c
>     @@ -346,6 +346,7 @@ nosy_ioctl(struct file *file, unsigned int
> cmd, unsigned long arg)
>         struct client *client = file->private_data;
>         spinlock_t *client_list_lock = &client->lynx->client_list_lock;
>         struct nosy_stats stats;
>     +   int ret;
>
>         switch (cmd) {
>         case NOSY_IOC_GET_STATS:
>     @@ -360,11 +361,15 @@ nosy_ioctl(struct file *file,
>                         return 0;
>
>         case NOSY_IOC_START:
>     +           ret = -EBUSY;
>                 spin_lock_irq(client_list_lock);
>     -           list_add_tail(&client->link, &client->lynx->client_list);
>     +           if (list_empty(&client->link)) {
>     +                   list_add_tail(&client->link,
> &client->lynx->client_list);
>     +                   ret = 0;
>     +           }
>                 spin_unlock_irq(client_list_lock);
>
>     -           return 0;
>     +           return ret;
>
>         case NOSY_IOC_STOP:
>                 spin_lock_irq(client_list_lock);
>

Yes, It works for me.  I have tested this patch in my environment, and the
bug will not be triggered by applying this patch.
You're right, traversing the list is unnecessary and unsafe.
I have learned a lot and I will be more careful next time I submit a patch
to the kernel.

Thanks,

Zheyu Ma

--000000000000a0f03a05bf202bdb
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

<div dir=3D"ltr"><div dir=3D"ltr"><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">=C2=A0 =C2=A0 --- a/drivers/firewire/nosy.c<br>=C2=A0 =C2=A0 +++=
 b/drivers/firewire/nosy.c<br>=C2=A0 =C2=A0 @@ -346,6 +346,7 @@ nosy_ioctl(=
struct file *file, unsigned int<br>cmd, unsigned long arg)<span style=3D"co=
lor:rgb(80,0,80)"><br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct client *client =3D=
 file-&gt;private_data;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 spinlock_t *client_l=
ist_lock =3D &amp;client-&gt;lynx-&gt;client_list_lock;<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 struct nosy_stats stats;<br></span>=C2=A0 =C2=A0 +=C2=A0 =C2=
=A0int ret;<br><br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 switch (cmd) {<br>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 case NOSY_IOC_GET_STATS:<br>=C2=A0 =C2=A0 @@ -360,11 +361=
,15 @@ nosy_ioctl(struct file *file,<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br><br>=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 case NOSY_IOC_START:<br>=C2=A0 =C2=A0 +=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D -EBUSY;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 spin_lock_irq(client_list_lock);<br>=C2=A0 =C2=
=A0 -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0list_add_tail(&amp;client-&gt=
;link, &amp;client-&gt;lynx-&gt;client_list);<br>=C2=A0 =C2=A0 +=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (list_empty(&amp;client-&gt;link)) {<br>=
=C2=A0 =C2=A0 +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0list_add_tail(&amp;client-&gt;link,<br>&amp;client-&gt;lynx-&gt;c=
lient_list);<br>=C2=A0 =C2=A0 +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D 0;<br>=C2=A0 =C2=A0 +=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0}<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 spin_unlock_irq(client_list_lock);<br><br>=C2=A0 =C2=A0 -=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>=C2=A0 =C2=A0 +=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0return ret;<br><br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
case NOSY_IOC_STOP:<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 spin_lock_irq(client_list_lock);<br></blockquote><div><br></div><div>Ye=
s, It works for me.=C2=A0 I have tested this patch in my environment, and t=
he bug will not be triggered by applying this patch.</div><div>You&#39;re r=
ight, traversing the list is unnecessary and unsafe.</div><div>I have learn=
ed a lot and I will be more careful next time I submit a patch to the kerne=
l.</div><div><br></div><div>Thanks,</div><div><br></div><div>Zheyu Ma</div>=
</div></div>

--000000000000a0f03a05bf202bdb--




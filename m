MIME-Version: 1.0
References: <1617433116-5930-1-git-send-email-zheyuma97@gmail.com>
 <CAHk-=wh+sw_cYnL2XyuhknOpOh1jEPURg-W=jS2CyW2=ud+zog@mail.gmail.com>
In-Reply-To: <CAHk-=wh+sw_cYnL2XyuhknOpOh1jEPURg-W=jS2CyW2=ud+zog@mail.gmail.com>
From: =?UTF-8?B?6ams5ZOy5a6H?= <zheyuma97@gmail.com>
Date: Sun, 4 Apr 2021 15:05:16 +0800
Message-ID: <CAMhUBjmMTX7=0U8T7_Yijci9KEsKEBQ-yQyzMWpLz0xhS+-bFA@mail.gmail.com>
Subject: Re: [PATCH] firewire: nosy: Fix a use-after-free bug in nosy_ioctl()
Content-Type: multipart/alternative; boundary="000000000000bbc4bd05bf2034af"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linuxfoundation.org>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Security Officers <security@kernel.org>, Greg Kroah-Hartman <greg@kroah.com>

--000000000000bbc4bd05bf2034af
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, It works for me.  I have tested this patch in my environment, and the
bug will not be triggered by applying this patch.
You're right, traversing the list is unnecessary and unsafe.
I have learned a lot and I will be more careful next time I submit a patch
to the kernel.

Thanks,

Zheyu Ma

Linus Torvalds <torvalds@linuxfoundation.org> =E4=BA=8E2021=E5=B9=B44=E6=9C=884=E6=
=97=A5=E5=91=A8=E6=97=A5 =E4=B8=8A=E5=8D=8812:05=E5=86=99=E9=81=93=EF=BC=9A

> On Fri, Apr 2, 2021 at 11:59 PM Zheyu Ma <zheyuma97@gmail.com> wrote:
> >
> >         case NOSY_IOC_START:
> > +               list_for_each_entry(tmp, &client->lynx->client_list,
> link)
> > +                       if (tmp =3D=3D client)
> > +                               return -EINVAL;
>
> I don't think this is safe.
>
> You are doing this list traversal outside the lock that protects it,
> which it taken a line later:
>
> >                 spin_lock_irq(client_list_lock);
> >                 list_add_tail(&client->link, &client->lynx->client_list=
);
> >                 spin_unlock_irq(client_list_lock);
>
> so the locking is wrong.
>
> However, I think that the proper fix is not just to move the code
> inside the locked region (which makes the error handling a bit more
> complex than just a return, of course), but to actually instead of
> traversing the list, just look if the "client->link" list is empty.
>
> That's what some other parts of that driver already do (ie
> nosy_poll()), so I think that ->link field is already always
> initialized properly (and it looks like all the list removal is using
> "list_del_init()" to initialize it after removing it from a list.
>
> So I think the patch should be something along the lines of
>
>     --- a/drivers/firewire/nosy.c
>     +++ b/drivers/firewire/nosy.c
>     @@ -346,6 +346,7 @@ nosy_ioctl(struct file *file, unsigned int
> cmd, unsigned long arg)
>         struct client *client =3D file->private_data;
>         spinlock_t *client_list_lock =3D &client->lynx->client_list_lock;
>         struct nosy_stats stats;
>     +   int ret;
>
>         switch (cmd) {
>         case NOSY_IOC_GET_STATS:
>     @@ -360,11 +361,15 @@ nosy_ioctl(struct file *file,
>                         return 0;
>
>         case NOSY_IOC_START:
>     +           ret =3D -EBUSY;
>                 spin_lock_irq(client_list_lock);
>     -           list_add_tail(&client->link, &client->lynx->client_list);
>     +           if (list_empty(&client->link)) {
>     +                   list_add_tail(&client->link,
> &client->lynx->client_list);
>     +                   ret =3D 0;
>     +           }
>                 spin_unlock_irq(client_list_lock);
>
>     -           return 0;
>     +           return ret;
>
>         case NOSY_IOC_STOP:
>                 spin_lock_irq(client_list_lock);
>
> instead. The above is obviously white-space damaged (on purpose - I
> don't want to take credit for this patch, I didn't find the problem,
> and I have not tested the above in any shape or form).
>
> Zheyu Ma, does something like that work for you?
>
> Comments? Anybody else?
>
>         Linus
>

--000000000000bbc4bd05bf2034af
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

<div dir=3D"ltr"><div class=3D"gmail-gs" style=3D"margin:0px;padding:0px 0p=
x 20px;width:1503px;font-family:Roboto,RobotoDraft,Helvetica,Arial,sans-ser=
if;font-size:medium"><div class=3D"gmail-"><div id=3D"gmail-:3h" class=3D"g=
mail-ii gmail-gt gmail-adP" style=3D"font-size:0.875rem;direction:ltr;margi=
n:8px 0px 0px;padding:0px"><div id=3D"gmail-:2s" class=3D"gmail-a3s gmail-a=
iL" style=3D"overflow:hidden;font-variant-numeric:normal;font-variant-east-=
asian:normal;font-stretch:normal;font-size:small;line-height:1.5;font-famil=
y:Arial,Helvetica,sans-serif"><div dir=3D"ltr"><div dir=3D"ltr"><div>Yes, I=
t works for me.=C2=A0 I have tested this patch in my environment, and the b=
ug will not be triggered by applying this patch.</div><div>You&#39;re right=
, traversing the list is unnecessary and unsafe.</div><div>I have learned a=
 lot and I will be more careful next time I submit a patch to the kernel.</=
div><div><br></div><div>Thanks,</div><div><br></div><div>Zheyu Ma</div></di=
v></div></div></div></div></div></div><br><div class=3D"gmail_quote"><div d=
ir=3D"ltr" class=3D"gmail_attr">Linus Torvalds &lt;<a href=3D"mailto:torval=
ds@linuxfoundation.org">torvalds@linuxfoundation.org</a>&gt; =E4=BA=8E2021=E5=B9=B44=E6=9C=88=
4=E6=97=A5=E5=91=A8=E6=97=A5 =E4=B8=8A=E5=8D=8812:05=E5=86=99=E9=81=93=EF=
=BC=9A<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Fri, A=
pr 2, 2021 at 11:59 PM Zheyu Ma &lt;<a href=3D"mailto:zheyuma97@gmail.com"=
 target=3D"_blank">zheyuma97@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case NOSY_IOC_START:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0list_for_each_=
entry(tmp, &amp;client-&gt;lynx-&gt;client_list, link)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0if (tmp =3D=3D client)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -EINVAL;<br>
<br>
I don&#39;t think this is safe.<br>
<br>
You are doing this list traversal outside the lock that protects it,<br>
which it taken a line later:<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0spin_lock=
_irq(client_list_lock);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0list_add_=
tail(&amp;client-&gt;link, &amp;client-&gt;lynx-&gt;client_list);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0spin_unlo=
ck_irq(client_list_lock);<br>
<br>
so the locking is wrong.<br>
<br>
However, I think that the proper fix is not just to move the code<br>
inside the locked region (which makes the error handling a bit more<br>
complex than just a return, of course), but to actually instead of<br>
traversing the list, just look if the &quot;client-&gt;link&quot; list is e=
mpty.<br>
<br>
That&#39;s what some other parts of that driver already do (ie<br>
nosy_poll()), so I think that -&gt;link field is already always<br>
initialized properly (and it looks like all the list removal is using<br>
&quot;list_del_init()&quot; to initialize it after removing it from a list.=
<br>
<br>
So I think the patch should be something along the lines of<br>
<br>
=C2=A0 =C2=A0 --- a/drivers/firewire/nosy.c<br>
=C2=A0 =C2=A0 +++ b/drivers/firewire/nosy.c<br>
=C2=A0 =C2=A0 @@ -346,6 +346,7 @@ nosy_ioctl(struct file *file, unsigned in=
t<br>
cmd, unsigned long arg)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct client *client =3D file-&gt;private_data=
;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 spinlock_t *client_list_lock =3D &amp;client-&g=
t;lynx-&gt;client_list_lock;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nosy_stats stats;<br>
=C2=A0 =C2=A0 +=C2=A0 =C2=A0int ret;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 switch (cmd) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case NOSY_IOC_GET_STATS:<br>
=C2=A0 =C2=A0 @@ -360,11 +361,15 @@ nosy_ioctl(struct file *file,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 return 0;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case NOSY_IOC_START:<br>
=C2=A0 =C2=A0 +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D -EBUSY;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 spin_lock_irq(clien=
t_list_lock);<br>
=C2=A0 =C2=A0 -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0list_add_tail(&amp;=
client-&gt;link, &amp;client-&gt;lynx-&gt;client_list);<br>
=C2=A0 =C2=A0 +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (list_empty(&amp=
;client-&gt;link)) {<br>
=C2=A0 =C2=A0 +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0list_add_tail(&amp;client-&gt;link,<br>
&amp;client-&gt;lynx-&gt;client_list);<br>
=C2=A0 =C2=A0 +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0ret =3D 0;<br>
=C2=A0 =C2=A0 +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 spin_unlock_irq(cli=
ent_list_lock);<br>
<br>
=C2=A0 =C2=A0 -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
=C2=A0 =C2=A0 +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return ret;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case NOSY_IOC_STOP:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 spin_lock_irq(clien=
t_list_lock);<br>
<br>
instead. The above is obviously white-space damaged (on purpose - I<br>
don&#39;t want to take credit for this patch, I didn&#39;t find the problem=
,<br>
and I have not tested the above in any shape or form).<br>
<br>
Zheyu Ma, does something like that work for you?<br>
<br>
Comments? Anybody else?<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Linus<br>
</blockquote></div>

--000000000000bbc4bd05bf2034af--




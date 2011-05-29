MIME-Version: 1.0
In-Reply-To: <20110529234416.7f6f2d53@stein>
References: <1306688839-18732-1-git-send-email-august@augustl.com>
	<20110529234416.7f6f2d53@stein>
From: August Lilleaas <august@augustl.com>
Date: Mon, 30 May 2011 00:11:50 +0200
Message-ID: <BANLkTinoaAt4YamyDoOGbsDhCMBGZhz_rw@mail.gmail.com>
Subject: Re: [PATCH] Firewire: net: replacing deprecated
	__attribute__((packed)) with __packed
Content-Type: multipart/alternative; boundary=bcaec5396584329cb704a4718231
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

--bcaec5396584329cb704a4718231
Content-Type: text/plain; charset=ISO-8859-1

On Sun, May 29, 2011 at 11:44 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de>wrote:

> Who deprecated it and why?
>

To be frank, the motivation for this patch was a message from script/
checkpatch.pl when scouring random files for warnings. (This is my first
contribution to the kernel.)

Just did some much needed investigation though. It was deprecated for
portability, specifically to avoid GCC specific code. See commit
82ddcb040570411fc2d421d96b3e69711c670328.


>
> Shouldn't you add "#include <linux/compiler.h>" now?
>

You're right. I'll read up on updating patches and get at it.


> --
> Stefan Richter
> -=====-==-== -=-= ===-=
> http://arcgraph.de/sr/
>

--bcaec5396584329cb704a4718231
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

On Sun, May 29, 2011 at 11:44 PM, Stefan Richter <span dir=3D"ltr">&lt;<a h=
ref=3D"mailto:stefanr@s5r6.in-berlin.de">stefanr@s5r6.in-berlin.de</a>&gt;</span> wrote:<=
div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">

Who deprecated it and why?<br></blockquote><div><br></div><div>To be frank,=
 the motivation for this patch was a message from script/<a href=3D"http://=
checkpatch.pl">checkpatch.pl</a> when scouring random files for warnings. (=
This is my first contribution to the kernel.)</div>

<div><br></div><div>Just did some much needed investigation though. It was =
deprecated for portability, specifically to avoid GCC specific code. See co=
mmit 82ddcb040570411fc2d421d96b3e69711c670328.=A0</div><div>=A0</div><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex;">


<br>
Shouldn&#39;t you add &quot;#include &lt;linux/compiler.h&gt;&quot; now?<br=
></blockquote><div><br></div><div>You&#39;re right. I&#39;ll read up on upd=
ating patches and get at it.</div><div>=A0</div><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex;">


<font color=3D"#888888">--<br>
Stefan Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D -=3D-=3D =3D=3D=3D-=3D<br>
<a href=3D"http://arcgraph.de/sr/" target=3D"_blank">http://arcgraph.de/sr/=
</a><br>
</font></blockquote></div><br>

--bcaec5396584329cb704a4718231--




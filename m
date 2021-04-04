MIME-Version: 1.0
References: <1617433116-5930-1-git-send-email-zheyuma97@gmail.com>
 <CAHk-=wh+sw_cYnL2XyuhknOpOh1jEPURg-W=jS2CyW2=ud+zog@mail.gmail.com>
In-Reply-To: <CAHk-=wh+sw_cYnL2XyuhknOpOh1jEPURg-W=jS2CyW2=ud+zog@mail.gmail.com>
From: =?UTF-8?B?6ams5ZOy5a6H?= <zheyuma97@gmail.com>
Date: Sun, 4 Apr 2021 15:08:53 +0800
Message-ID: <CAMhUBjnhwGkg=x6TVg2Ly=pi9q1aBKBHhYWo_TmaOLGCp8sKLg@mail.gmail.com>
Subject: Re: [PATCH] firewire: nosy: Fix a use-after-free bug in nosy_ioctl()
Content-Type: multipart/alternative; boundary="000000000000ac0f5e05bf2041a3"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linuxfoundation.org>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Security Officers <security@kernel.org>, Greg Kroah-Hartman <greg@kroah.com>

--000000000000ac0f5e05bf2041a3
Content-Type: text/plain; charset="UTF-8"

Yes, It works for me.  I have tested this patch in my environment, and the
bug will not be triggered by applying this patch.
You're right, traversing the list is unnecessary and unsafe.
I have learned a lot and I will be more careful next time I submit a patch
to the kernel.

Thanks,

Zheyu Ma

--000000000000ac0f5e05bf2041a3
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail-gs" style=3D"margin:0=
px;padding:0px 0px 20px;width:1503px;font-family:Roboto,RobotoDraft,Helveti=
ca,Arial,sans-serif;font-size:medium"><div class=3D"gmail-"><div id=3D"gmai=
l-:me" class=3D"gmail-ii gmail-gt gmail-adP" style=3D"font-size:0.875rem;di=
rection:ltr;margin:8px 0px 0px;padding:0px"><div id=3D"gmail-:2xn" class=3D=
"gmail-a3s gmail-aiL" style=3D"overflow:hidden;font-variant-numeric:normal;=
font-variant-east-asian:normal;font-stretch:normal;font-size:small;line-hei=
ght:1.5;font-family:Arial,Helvetica,sans-serif"><div dir=3D"ltr"><div dir=
=3D"ltr"><div>Yes, It works for me.=C2=A0 I have tested this patch in my en=
vironment, and the bug will not be triggered by applying this patch.</div><=
div>You&#39;re right, traversing the list is unnecessary and unsafe.</div><=
div>I have learned a lot and I will be more careful next time I submit a pa=
tch to the kernel.</div><div><br></div><div>Thanks,</div><div><br></div><di=
v>Zheyu Ma</div></div></div></div></div></div></div></div></div>

--000000000000ac0f5e05bf2041a3--




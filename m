From: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <1522058199.20031205205042@php-site.de>
Subject: Re: asynchronous write
In-Reply-To: <200312051634.31204.alois.flamme@gmx.de>
References: <200312041758.18292.alois.flamme@gmx.de>
 <221100432.20031204232451@php-site.de> <200312051634.31204.alois.flamme@gmx.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  5 11:51:04 2003
Content-Type: text/plain; charset="ISO-8859-15"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Alois Flammensboeck <alois.flamme@gmx.de>

Hi Alois,

Attachments: <none>
Friday, December 5, 2003, 4:34:31 PM, you wrote:

> Yes, I've registered an adressrange (1024 Bytes from 0xF0000000, access_r=
ights
> and notification_options =3D RAW1394_ARM_READ|RAW1394_ARM_WRITE). I've se=
t a
> raw1394_arm_reqhandle. The callback is going to be called after arm_regis=
ter.
> Is this right?

That's absolutely right but the IEEE address is a 48 Bit Value, so
please take care about this. That means you have to use:

int notification_options =3D RAW1394_ARM_READ|RAW1394_ARM_WRITE;
raw1394_arm_register(handle, 0xF00000000000LL, 1024, 0, notification_option=
s, notification_options, notification_options,0);

If you need access to data use the void * parameter.

> I write from the other node to the addressspace on this node. The paramet=
er
> node of the function raw1394_write is made up of 6 bits for node and 10 b=
its
> for bus.
> Am I right?
That's right.

> Bus is 1023 and targetnode is 0 so the parameter must be 0xFFC0 ?
That's still right :)

> Now if I write to node 0 nothing will happen. Of course I do loop_iterate=
 at
> the receiving node.
> What am I doing wrong?

Are you sure it is Node "0"? You have to know if you have two 2 PC's
connected you will always have 2 Nodes on the bus. So the other one it is n=
ot
necessarily node 0.

> Do I need kernel 2.6 for this??? I thought I need 2.6 only for get_buffer.
I though so, too but after research and Alexander's help I realized
Asychronous READ and WRITE is of course implemented since the first
release of the IEEE 1394 subsystem. The FCP functionality is build on
the top of the Asychronous READ WRITE :) (without buffer handling).

yours
Matthias H=E4nel

PS.:
If you need buffer handling like get_buf, I will try to get a more
sophisticated handling running in the near future. I can't
promise ;)






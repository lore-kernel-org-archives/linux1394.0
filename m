From: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <221100432.20031204232451@php-site.de>
Subject: Re: asynchronous write
In-Reply-To: <200312041758.18292.alois.flamme@gmx.de>
References: <200312041758.18292.alois.flamme@gmx.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  4 14:25:02 2003
Content-Type: text/plain; charset="ISO-8859-15"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Alois Flammensboeck <alois.flamme@gmx.de>

Hi Alois,

Attachments: <none>
Thursday, December 4, 2003, 5:58:18 PM, you wrote:

> Hi,
> I'd like to test asyncronous transmission with the start_write function f=
rom
> libraw 1394, but I don't understand what address in the write function me=
ans!
> Unfortunatly there's not very much documentation about using libraw1394 to
> asynchronous transmission. I want to send a packet from pc a to pc b. How=
 can
> I do that. I don't understand that. Isochron transmission is rather simple
> but asynchron...... I hope someone could help me, because I have to devel=
ope
> an Firewire-Application for Communication with a DSP and I don't know if I
> should use isochr. or asynchr. transmission. so I'd like to test it.

Actually,  I  had the same problems like you. First of all you have to
know  there  is no event that's signaling a new asynchronous transfer.
BUT  you  can  use  the  ARM (Address Range Mapping) functions. If you
register  a  address  range assuming 0x0000000004LL till 0x000000004LL
you  will  get a notification if someone writes to this range. Use the
appropriate  function for the asynchronous write (I can't remember). I
will provide a small sample program for asynchronous Read and Write as
soon  I  have  enough  time  :)  If you do have some problems with the
actual  firewire  1394a  standard stuff there is a very good book from
Addison Wesley.


cheers
Matthias H=E4nel






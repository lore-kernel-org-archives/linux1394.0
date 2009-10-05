MIME-Version: 1.0
In-Reply-To: <tkrat.f4970b0de587f089@s5r6.in-berlin.de>
References: <1254262438-31323-1-git-send-email-justinmattock@gmail.com>
	<1254262438-31323-2-git-send-email-justinmattock@gmail.com>
	<tkrat.f4970b0de587f089@s5r6.in-berlin.de>
Date: Sun, 4 Oct 2009 17:23:21 -0700
Message-ID: <dd18b0c30910041723p9b503f3ta84867d6ec241db9@mail.gmail.com>
Subject: Re: [PATCH] Update the e-mail for the userspace tools to use 
	ohci1394_dma=early for debugging.
From: Justin Mattock <justinmattock@gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Sat, Oct 3, 2009 at 1:15 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> On 29 Sep, Justin P. Mattock wrote:
>> ---
>> =A0Documentation/debugging-via-ohci1394.txt | =A0 =A08 ++++----
>> =A01 files changed, 4 insertions(+), 4 deletions(-)
>>
>> diff --git a/Documentation/debugging-via-ohci1394.txt b/Documentation/de=
bugging-via-ohci1394.txt
>> index 59a91e5..8be3c78 100644
>> --- a/Documentation/debugging-via-ohci1394.txt
>> +++ b/Documentation/debugging-via-ohci1394.txt
>> @@ -64,14 +64,14 @@ be used to view the printk buffer of a remote machin=
e, even with live update.
>>
>> =A0Bernhard Kaindl enhanced firescope to support accessing 64-bit machin=
es
>> =A0from 32-bit firescope and vice versa:
>> -- ftp://ftp.suse.de/private/bk/firewire/tools/firescope-0.2.2.tar.bz2
>> +- http://halobates.de/firewire/firescope-0.2.2.tar.bz2
>>
>> =A0and he implemented fast system dump (alpha version - read README.txt):
>> -- ftp://ftp.suse.de/private/bk/firewire/tools/firedump-0.1.tar.bz2
>> +- http://halobates.de/firewire/firedump-0.1.tar.bz2
>>
>> =A0There is also a gdb proxy for firewire which allows to use gdb to acc=
ess
>> =A0data which can be referenced from symbols found by gdb in vmlinux:
>> -- ftp://ftp.suse.de/private/bk/firewire/tools/fireproxy-0.33.tar.bz2
>> +- http://halobates.de/firewire/fireproxy-0.33.tar.bz2
>>
>> =A0The latest version of this gdb proxy (fireproxy-0.34) can communicate=
 (not
>> =A0yet stable) with kgdb over an memory-based communication module (kgdb=
om).
>> @@ -178,7 +178,7 @@ Step-by-step instructions for using firescope with e=
arly OHCI initialization:
>>
>> =A0Notes
>> =A0-----
>> -Documentation and specifications: ftp://ftp.suse.de/private/bk/firewire=
/docs
>> +Documentation and specifications: http://halobates.de/firewire/
>>
>> =A0FireWire is a trademark of Apple Inc. - for more information please r=
efer to:
>> =A0http://en.wikipedia.org/wiki/FireWire
>
> I don't see this patch in linux-next yet, hence I picked it up committed
> it to linux1394-2.6.git.
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D--=3D =3D-=3D- ---=3D=3D
> http://arcgraph.de/sr/
>
>

Alright cool.

--=20
Justin P. Mattock




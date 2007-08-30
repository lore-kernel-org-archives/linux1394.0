In-Reply-To: <59ad55d30708271004y6fbfa1a0j11d02d74d24d16c@mail.gmail.com>
References: <200708261939.l7QJdpqb000314@cichlid.com>
	<46D1E6C2.3040207@s5r6.in-berlin.de>
	<op.txottqqv9zd2pf@mail.cichlid.com>
	<46D26A5C.4090201@s5r6.in-berlin.de>
	<59ad55d30708271004y6fbfa1a0j11d02d74d24d16c@mail.gmail.com>
Mime-Version: 1.0 (Apple Message framework v752.3)
Message-Id: <9A93F3DF-03B9-4AD8-8D4B-EE26AF397089@dennedy.org>
From: Dan Dennedy <dan@dennedy.org>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
Date: Wed, 29 Aug 2007 19:28:49 -0700
Content-Type: text/plain; charset="ISO-8859-1"; delsp=yes; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>


On Aug 27, 2007, at 10:04 AM, Kristian H=F8gsberg wrote:

> On 8/27/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> Andrew Burgess wrote:
>>> On Sun, 26 Aug 2007 13:46:58 -0700, Stefan Richter
>>> <stefanr@s5r6.in-berlin.de> wrote:
>>>
>>>> Sure, testing of the new drivers would be welcome.  Here is a=20=20
>>>> minimal
>>>> description how to patch libraw1394 for firewire-core's interface:
>>>> http://wiki.linux1394.org/JujuMigration#libraries
>>>
>>> athlon:firewire > git clone git://people.freedesktop.org/~krh/=20
>>> libraw1394
>>> Initialized empty Git repository in /src/firewire/libraw1394/.git/
>>> fatal: The remote end hung up unexpectedly
>>> fetch-pack from 'git://people.freedesktop.org/~krh/libraw1394'=20=20
>>> failed.
>>>
>>> googling seems to imply the url is wrong?
>>
>> http://gitweb.freedesktop.org/?p=3Dusers/krh/libraw1394.git says it's
>> correct, and it was correct when I tried it in early July.  I get the
>> error now too.
>>
>> Kristian also made a tarball available somewhere but I don't remember
>> when he announced it on the list, hence haven't found it in my=20=20
>> mbox yet.
>
> Sigh, freedesktop.org is broken right now, they updated part of the
> ldap setup and lost a bunch of accounts in the process.  In the mean
> time, I've pushed my local repo to here:
>
>   http://people.redhat.com/krh/libraw1394.git
>
> which is uptodate with the freedesktop.org copy.  git to the rescue.
>
> As for the streaming problem, you may hit a limitation in the new
> stack with your VIA chipsetl; at this point, iso reception requires an
> OHCI 1.1 chipset and the VIA 6303 is only 1.0 compliant.  I have a
> TODO-item left to implement a software fallback for OHCI 1.0 cards, I
> hope I can get some time to actually do that soon.
>
> As for libraw1394 repo location: maybe we should put it on
> linux1394.org, and I guess we should make a release at some point?
> What about moving to git permanently for libraw1394? Dan?
>
I am for moving the git repo to linux1394.org, but I am not sure=20=20
what's involved. I am interested in greater personal usage of git, so=20=20
I will look into this. I am also curious about how we could make this=20=20
a dual-compatible lib. I know ArchLinux latest kernels has both=20=20
ieee1394 and firewire sets of modules, leading to some=20=20
unpredictability, with only the ieee1394 compatible version of=20=20
libraw1394. With more and more distros picking up firewire, I need to=20=20
make the libraw1394 situation more official.

Also, as an update, I have OHCI 1.1 hardware now in my main dev=20=20
system, and I did get juju to stream, but with intermittent success.

I will set a goal of Sept 16 to try to setup or arrange setup of git=20=20
on linux1394.org and to look into a dual mode libraw1394.





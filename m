MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <4A788798.5050507@s5r6.in-berlin.de>
References: <20090804155426.GV10404@ltw.loris.tv>
	<20090804163626.20105.qmail@stuge.se>
	<4A788798.5050507@s5r6.in-berlin.de>
Date: Tue, 4 Aug 2009 14:57:00 -0700
Message-ID: <27dd34e60908041457j5fea12b0odfa81222aa72aad2@mail.gmail.com>
Subject: Re: linux1394.org
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Stuge <peter@stuge.se>, Ben Collins <ben.collins@ubuntu.com>

The Subversion repo is not that critical to me as the libraw1394 and
libiec61883 maintainer. I have a git repo of libraw1394 already on
dennedy.org. I can push libiec61883 to there as well (minus the svn
history for now :-( ), and then make sure the wiki has the git pull
info as well as gitweb links  And then, I can setup a push to
kernel.org as well. I am out of town for the next couple of days, but
I can do some things remotely. Other things can wait for my return.

Can the tarballs be attached to the wiki? There is also still a
libraw1394 project at SourceForge to which I can upload the tarballs
for hosting downloads.

On Tue, Aug 4, 2009 at 12:10 PM, Stefan
Richter<stefanr@s5r6.in-berlin.de> wrote:
> Peter Stuge wrote:
>>
>> Hi Adrian,
>>
>> Adrian Knoth wrote:
>>>
>>> No nameservers for linux1394.org.
>>
>> I'm so spoilt by dnsqr output. :p
>>
>>
>>> whois:
>>>
>>> Domain Name:LINUX1394.ORG
>>> Created On:30-Jul-2002 17:14:30 UTC
>>> Last Updated On:01-Aug-2009 10:07:18 UTC
>>> Expiration Date:30-Jul-2010 17:14:30 UTC
>>
>> ..
>>>
>>> Name Server:NS1.PHUNNYPHARM.ORG
>>> Name Server:NS.SWISSDISK.COM
>>
>> Affilias has a really good system with instant-on for new domain name
>> registrations. It is quite possible that they are equally quick to
>> respond to expired domain names.
>>
>> Looking at the last updated and expiration date, it is concievable
>> that the domain name actually was deactiveated on July 30, and then
>> renewed on August 1.
>>
>> Maybe the name servers just aren't back in the org. zone yet. I would
>> give it another day or two.
>
> <ben.collins@ubuntu.com> might work for the moment. =A0(Cc'd)
>
> Ben, is this just a glitch, or should somebody of the currently active
> linux1394 people lend a hand in some way?
>
>>> Unfortunately, all the links to libiec61883 in the 1394wiki point
>>> to linux1394.org.
>>>
>>> I was looking for the latest upstream version, though I still don't
>>> know if there's libiec61883-1.3 and where to get it, except from
>>> svn.linux1394.org)
>
> Was it actually in SVN? =A0I think there were just tarball releases.
> Anyway, Dan has the master copy. :-) =A0I have got the following:
> $ md5sum lib{iec61883,raw1394}-*.tar.gz
> 7f531c1599bfe8f385a2cb4e56e9d93b =A0libiec61883-1.0.0.tar.gz
> 08f46840912ae2032499186228842a32 =A0libiec61883-1.1.0.tar.gz
> 8af39fff74988073c3ad53fbab147da9 =A0libiec61883-1.2.0.tar.gz
> bd0b262d017631c171385db64b6e659d =A0libraw1394-1.1.0.tar.gz
> eea394f74afecd6a22f74110128c9fb6 =A0libraw1394-1.2.0.tar.gz
> e6210ff05b7f4ec0401ad3d11f493e1a =A0libraw1394-1.2.1.tar.gz
> c5d9ab62bd25dba96af010b3471e816a =A0libraw1394-1.3.0.tar.gz
> f037629cc02509d4f24f6170bd656694 =A0libraw1394-2.0.0.tar.gz
> 250313444b0ddfad6d82db237ee71c32 =A0libraw1394-2.0.3.tar.gz
> 38d6dad9c90dcb776574af0ee93bda33 =A0libraw1394-2.0.4.tar.gz
>
>> This is of course bad. Does anyone know the IP of the different
>> names, so that people who want to can add them to their hosts file
>> while the DNS issue is figured out?
>>
>>
>> //Peter
>
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D--=3D =3D--- --=3D--
> http://arcgraph.de/sr/
>



--=20
+-DRD-+




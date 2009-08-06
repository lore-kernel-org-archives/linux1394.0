Message-ID: <4A7A2685.3040006@s5r6.in-berlin.de>
Date: Thu, 06 Aug 2009 02:40:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: linux1394.org
References: <20090804155426.GV10404@ltw.loris.tv>	
	<20090804163626.20105.qmail@stuge.se>	
	<4A788798.5050507@s5r6.in-berlin.de>
	<27dd34e60908050811o4c06972dnca816158a643f896@mail.gmail.com>
In-Reply-To: <27dd34e60908050811o4c06972dnca816158a643f896@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Peter Stuge <peter@stuge.se>, Ben Collins <ben.collins@ubuntu.com>

Dan Dennedy wrote:
> On Tue, Aug 4, 2009 at 12:10 PM, Stefan
> Richter<stefanr@s5r6.in-berlin.de> wrote:
>> $ md5sum lib{iec61883,raw1394}-*.tar.gz
>> 7f531c1599bfe8f385a2cb4e56e9d93b  libiec61883-1.0.0.tar.gz
>> 08f46840912ae2032499186228842a32  libiec61883-1.1.0.tar.gz
>> 8af39fff74988073c3ad53fbab147da9  libiec61883-1.2.0.tar.gz
> 
> All of the above are OK
> 
>> bd0b262d017631c171385db64b6e659d  libraw1394-1.1.0.tar.gz
> 
> I have 594eba7a23370b54f2779ca20b9414f9 for 1.1.0. Just remove that for now.

I took the one from sf.net's libraw1394 download section, it matches 
your md5sum.

>> eea394f74afecd6a22f74110128c9fb6  libraw1394-1.2.0.tar.gz
>> e6210ff05b7f4ec0401ad3d11f493e1a  libraw1394-1.2.1.tar.gz
>> c5d9ab62bd25dba96af010b3471e816a  libraw1394-1.3.0.tar.gz
>> f037629cc02509d4f24f6170bd656694  libraw1394-2.0.0.tar.gz
>> 250313444b0ddfad6d82db237ee71c32  libraw1394-2.0.3.tar.gz
>> 38d6dad9c90dcb776574af0ee93bda33  libraw1394-2.0.4.tar.gz
> 
> All of the above are OK, but  also have versions 2.0.1 and 2.0.2.

Could you send me those two when it's convenient?  I apparently skipped 
downloading them when they came out because I ran the git version at 
that time.

So, here are new URLs to get the libraries.  These will probably stay 
permanently available; whether they will be just a mirror or could be 
useful to become the primary source is something that remains to be seen.

libiec61883 and libraw1394 tarballs:

http://www.kernel.org/pub/linux/libs/ieee1394/
ftp://ftp.kernel.org/pub/linux/libs/ieee1394/

libraw1394 git:

git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git
http://www.kernel.org/pub/scm/libs/ieee1394/libraw1394.git

libraw1394 gitweb:

http://git.kernel.org/?p=libs/ieee1394/libraw1394.git

I haven't copied md5sum text files to the http and ftp directory because 
I am not the creator of the tarballs after all.  There are 
auto-generated gpg signatures of the tarballs though.  The meaning of 
the signatures is explained at http://www.kernel.org/signature.html .
-- 
Stefan Richter
-=====-==--= =--- --==-
http://arcgraph.de/sr/




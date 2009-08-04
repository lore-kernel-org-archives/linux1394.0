Message-ID: <4A788798.5050507@s5r6.in-berlin.de>
Date: Tue, 04 Aug 2009 21:10:16 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: linux1394.org
References: <20090804155426.GV10404@ltw.loris.tv>
	<20090804163626.20105.qmail@stuge.se>
In-Reply-To: <20090804163626.20105.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Peter Stuge <peter@stuge.se>, Dan Dennedy <dan@dennedy.org>, Ben Collins <ben.collins@ubuntu.com>

Peter Stuge wrote:
> Hi Adrian,
> 
> Adrian Knoth wrote:
>> No nameservers for linux1394.org.
> 
> I'm so spoilt by dnsqr output. :p
> 
> 
>> whois:
>>
>> Domain Name:LINUX1394.ORG
>> Created On:30-Jul-2002 17:14:30 UTC
>> Last Updated On:01-Aug-2009 10:07:18 UTC
>> Expiration Date:30-Jul-2010 17:14:30 UTC
> ..
>> Name Server:NS1.PHUNNYPHARM.ORG
>> Name Server:NS.SWISSDISK.COM
> 
> Affilias has a really good system with instant-on for new domain name
> registrations. It is quite possible that they are equally quick to
> respond to expired domain names.
> 
> Looking at the last updated and expiration date, it is concievable
> that the domain name actually was deactiveated on July 30, and then
> renewed on August 1.
> 
> Maybe the name servers just aren't back in the org. zone yet. I would
> give it another day or two.

<ben.collins@ubuntu.com> might work for the moment.  (Cc'd)

Ben, is this just a glitch, or should somebody of the currently active 
linux1394 people lend a hand in some way?

>> Unfortunately, all the links to libiec61883 in the 1394wiki point
>> to linux1394.org.
>>
>> I was looking for the latest upstream version, though I still don't
>> know if there's libiec61883-1.3 and where to get it, except from
>> svn.linux1394.org)

Was it actually in SVN?  I think there were just tarball releases.
Anyway, Dan has the master copy. :-)  I have got the following:
$ md5sum lib{iec61883,raw1394}-*.tar.gz
7f531c1599bfe8f385a2cb4e56e9d93b  libiec61883-1.0.0.tar.gz
08f46840912ae2032499186228842a32  libiec61883-1.1.0.tar.gz
8af39fff74988073c3ad53fbab147da9  libiec61883-1.2.0.tar.gz
bd0b262d017631c171385db64b6e659d  libraw1394-1.1.0.tar.gz
eea394f74afecd6a22f74110128c9fb6  libraw1394-1.2.0.tar.gz
e6210ff05b7f4ec0401ad3d11f493e1a  libraw1394-1.2.1.tar.gz
c5d9ab62bd25dba96af010b3471e816a  libraw1394-1.3.0.tar.gz
f037629cc02509d4f24f6170bd656694  libraw1394-2.0.0.tar.gz
250313444b0ddfad6d82db237ee71c32  libraw1394-2.0.3.tar.gz
38d6dad9c90dcb776574af0ee93bda33  libraw1394-2.0.4.tar.gz

> This is of course bad. Does anyone know the IP of the different
> names, so that people who want to can add them to their hosts file
> while the DNS issue is figured out?
> 
> 
> //Peter

-- 
Stefan Richter
-=====-==--= =--- --=--
http://arcgraph.de/sr/




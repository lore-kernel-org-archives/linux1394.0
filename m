Message-ID: <45EF3A2A.6070609@s5r6.in-berlin.de>
Date: Wed, 07 Mar 2007 23:18:18 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fixed-history juju branch at git.kernel.org
References: <tkrat.fe9aa77da3ab3b81@s5r6.in-berlin.de>	<45ED7E81.5060002@redhat.com>
	<45EF30E8.1090903@s5r6.in-berlin.de>
	<59ad55d30703071350o7fa1dd11j115d3d0a989c9679@mail.gmail.com>
In-Reply-To: <59ad55d30703071350o7fa1dd11j115d3d0a989c9679@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On 3/7/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> I could
>>   - base that branch on 2.6.20 and include both
>>     "Add PCI class ID for firewire OHCI controllers." and
>>     "firewire: fw-ohci: remove unnecessary macro"
>>   - base it on 2.6.21-rc3 and include
>>     "firewire: fw-ohci: remove unnecessary macro"
>>     ("Add PCI class ID..." was merged post 2.6.20, pre 2.6.21-rc1)
>>   - base it on 2.6.20 and omit both
>>     "Add PCI class ID for firewire OHCI controllers." and
>>     "firewire: fw-ohci: remove unnecessary macro"
>>
>> Do you have a preference or don't you care? :-)
>> I'm tempted to do the latter.
> 
> Whichever is easier for you.  I'm maintaing a patch in the fedora
> kernel RPM, so it's easier for me with the more recent starting point.
>  I'll have to merge the fixed branch with the tag the RPM is based on
> to create the patch anyway, though, so I guess it doesn't really
> matter.

Merging that branch to anything more recent than its starting point (or
in the future: its last syncing point with Linus' tree) will work
without manual intervention. Using it with anything older will be more
work. But people who want to do this could also try my unofficial
quilt-generated patchkits. (Or ask me to provide them via git too.)
-- 
Stefan Richter
-=====-=-=== --== --===
http://arcgraph.de/sr/




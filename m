Message-ID: <49441769.1060209@s5r6.in-berlin.de>
Date: Sat, 13 Dec 2008 21:13:29 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 12206] Freecom 1TB Firewire drive claims max_rom = 2 but
	can only handle max_rom = 0
References: <20081212220902.10115108040@picon.linux-foundation.org>
	<4942E4E0.2030109@s5r6.in-berlin.de>
	<tkrat.cf2109296e2ea177@s5r6.in-berlin.de>
In-Reply-To: <tkrat.cf2109296e2ea177@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bugme-daemon@bugzilla.kernel.org

I wrote:
> I had a quick look at the max_rom field of a couple of SBP-2
> HDD enclosures here.  (HDDs are the type of devices where a quickly
> acting nodemgr on a bus with several devices matters most.)  I checked
> HDDs with the following bridge chips:
>   1x INIC-2430, 1x OXF911, 2x OXFW912, 1x OXUF922, 1x OXUF924DSB,
>   1x PL-3507, 1x TSB42AA9, 1x TSB42AA9
> Also CD-RWs with the following chips:
>   1x PL-3507, 2x (guessed) SYM13FW500
> 
> All of them had max_rom = 0, except the OXUF924DSB which had max_rom = 1
> (i.e. the 924 also supports 64-byte aligned 64-byte block read
> requests).

I now also checked a low-end IIDC camera (Fire-i), a low-end mini DV
camcorder, two OXFW970 based consumer audio devices, and a DVB box.  All
of them have max_rom = 0 too, except the DVB box which features max_rom
= 2 (read requests of up to 1kB supported).

> So, this anecdotal evidence indicates that the impact of a general
> limitation of nodemgr to quadlet reads would be of negligible impact in
> the large majority of use cases because quadlet reads are already used
> for most devices anyway.
-- 
Stefan Richter
-=====-==--- ==-- -==-=
http://arcgraph.de/sr/




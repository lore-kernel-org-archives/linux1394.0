Date: Wed, 22 Jan 2014 14:49:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: race condition when setting config ROM
Message-ID: <20140122144949.061ae3ff@stein>
In-Reply-To: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
References: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

On Jan 15 Stephan Gatzka wrote:
[...]
> Unfortunately I've already seen remote accesses to configRom[0] and 
> configRom[2] where the endianess of both were wrong. I'm not sure if 
> this race condition alone is responsible for that but it might be.

Are the target OHCIs claiming compatibility with OHCI-1394 1.0 or 1.1?
If the former, then transient corruptions of the ConfigROM image are just a
fact of life.
https://ieee1394.wiki.kernel.org/index.php/OHCI_Changelogs

If the latter, then we or the OHCI or both are doing something wrong.
I haven't analyzed this yet.
-- 
Stefan Richter
-=====-====- ---= =-==-
http://arcgraph.de/sr/




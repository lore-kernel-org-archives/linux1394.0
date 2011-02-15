Date: Tue, 15 Feb 2011 21:31:52 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
Message-ID: <20110215213152.0a254662@stein>
In-Reply-To: <4D5A3E57.1020800@ladisch.de>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<20110210221918.GN17349@redhat.com> <4D54E78D.3060100@ladisch.de>
	<20110214211629.GP17349@redhat.com> <4D5A3E57.1020800@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Feb 15 Clemens Ladisch wrote:
> Jay Fenlason wrote:
> > [test@fenlason-lab4 ~]$ for ((i=0;i<256;i++)); do /local/pkgs/jujuutils-0.0/bin/firewire-request /dev/fw2 fcp 04ff$(printf "%02x" $i) ; done | grep -v '000: 08'
> > response: 000: 0c ff 00                                        ...
> > response: 000: 0c ff 02 00 01 00 00 01                         ........
> > response: 000: 0c ff 19                                        ...
> > response: 000: 0c ff 30 07 08 00 00 00                         ..0.....
> > response: 000: 0c ff 31 07 08 ff ff ff                         ..1.....
> > response: 000: 0c ff b8                                        ...
> 
> I wonder if returning parameters for some of the General Inquiry
> commands is a bug of Oxford's firmware, or if some of these parts
> of the firmware were written by Griffin.
> 
> Stefan, do the LaCie speakers return the same?

fw9: LaCie SA OXFW 970

$ for ((i=0;i<256;i++)); do firewire-request /dev/fw9 fcp 04ff$(printf "%02x" $i); done | grep -v ': 08'
response: 000: 0c ff 00                                        ...
response: 000: 0c ff 02 00 01 00 00 01                         ........
response: 000: 0c ff 08                                        ...
response: 000: 0c ff 09                                        ...
response: 000: 0c ff 19                                        ...
response: 000: 0c ff 30 07 08 00 d0 4b                         ..0....K
response: 000: 0c ff b8                                        ...


FWIW, opcode 31 alias SUBUNIT INFO is absent in my FireWave.

fw5: Griffin Technology FireWave

$ for ((i=0;i<256;i++)); do firewire-request /dev/fw5 fcp 04ff$(printf "%02x" $i); done | grep -v ': 08'
response: 000: 0c ff 00                                        ...
response: 000: 0c ff 02 00 01 00 00 01                         ........
response: 000: 0c ff 19                                        ...
response: 000: 0c ff 30 07 08 00 00 00                         ..0.....
response: 000: 0c ff b8                                        ...
-- 
Stefan Richter
-=====-==-== --=- -====
http://arcgraph.de/sr/




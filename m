Subject: Re: Corrupted filesystem with new Firewire stack
From: "Martin K. Petersen" <mkp@mkp.net>
References: <9d2cd630708151447u7e415712u17e974859fbd5481@mail.gmail.com>
	<46C3EE1F.40309@s5r6.in-berlin.de>
Date: Fri, 17 Aug 2007 08:36:33 -0400
In-Reply-To: <46C3EE1F.40309@s5r6.in-berlin.de> (Stefan Richter's message of
	"Thu, 16 Aug 2007 08:26:39 +0200")
Message-ID: <yq1ps1m5odq.fsf@sermon.lab.mkp.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Gregor Jasny <gjasny@googlemail.com>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

>>>>> "Stefan" == Stefan Richter <stefanr@s5r6.in-berlin.de> writes:

Stefan> There were some similar reports involving that "status write
Stefan> for unknown orb".  I haven't found a way to reproduce it; I
Stefan> noticed it only once in the logs here so far.

I get those all the time.  Just do heavy ext3 I/O to the drive.

Happens here on both a G4 and an intel Mini.  Both running FC7.

Aug 17 08:24:08 mini kernel: firewire_sbp2: status write for unknown orb
Aug 17 08:25:08 mini kernel: firewire_sbp2: sbp2_scsi_abort
Aug 17 08:26:36 mini kernel: firewire_sbp2: status write for unknown orb
Aug 17 08:27:36 mini kernel: firewire_sbp2: sbp2_scsi_abort
Aug 17 08:33:51 mini kernel: firewire_sbp2: status write for unknown orb
Aug 17 08:34:51 mini kernel: firewire_sbp2: sbp2_scsi_abort

Lacie drive in both cases.

-- 
Martin K. Petersen      http://mkp.net/




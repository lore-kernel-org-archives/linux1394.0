Subject: Re: [PATCH] firewire: sbp2: allow WRITE SAME and REPORT SUPPORTED
	OPERATION CODES
From: "Martin K. Petersen" <martin.petersen@oracle.com>
References: <20121125184525.0b7967c4@stein>
Date: Mon, 26 Nov 2012 18:50:33 -0500
In-Reply-To: <20121125184525.0b7967c4@stein> (Stefan Richter's message of
	"Sun, 25 Nov 2012 18:45:25 +0100")
Message-ID: <yq18v9nsz3q.fsf@sermon.lab.mkp.net>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, "Martin K. Petersen" <martin.petersen@oracle.com>, linux-scsi@vger.kernel.org

>>>>> "Stefan" == Stefan Richter <stefanr@s5r6.in-berlin.de> writes:

Stefan,

Stefan> I did not try "sg_write_same" on any of the devices; but since
Stefan> the two SPC-3 devices are correctly identified as "fully
Stefan> provisioned", won't issue WRITE SAME to them either.

What if you have an SSD behind one of them?


Stefan> Hence let's remove the no_report_opcodes and no_write_same
Stefan> blacklist flags so that these commands can be used on
Stefan> respectively capable targets.

I just erred on the side of caution. If you are happy without belt and
suspenders that's perfectly ok with me :)

-- 
Martin K. Petersen	Oracle Linux Engineering




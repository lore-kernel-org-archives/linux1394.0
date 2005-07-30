Message-ID: <42EC0A1D.1090008@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Unplugging of SBP-2 devices still does not work
References: <42E29DF5.5090603@s5r6.in-berlin.de> <42E2A15A.2030609@s5r6.in-berlin.de> <20050726042640.GA17885@phunnypharm.org> <42EBF6A2.7040305@s5r6.in-berlin.de>
In-Reply-To: <42EBF6A2.7040305@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul 30 16:17:13 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, linux-scsi@vger.kernel.org

I wrote:
> According to dmesg with SBP2_DEBUGs enabled,
> scsi_remove_device() is entered but sbp2_logout_device() not.
> IOW scsi_remove_device() is not completed.

Another evidence of this is that "Synchronizing SCSI cache for
disk sda:" appears again when I shut the system down.

>> Perhaps you can turn on spinlock debug

Turns up nothing. I will dig through scsi_remove_device() but
it may take me a while to become accustomed with it.
-- 
Stefan Richter
-=====-=-=-= -=== =====
http://arcgraph.de/sr/




From: Ben Collins <bcollins@debian.org>
Subject: Re: A question for the rawiso and OHCI experts
Message-ID: <20030502171358.GB426@phunnypharm.org>
References: <1051740977.589.3352.camel@stevek> <20030430184133.A4716@morpheus> <1051747647.589.3413.camel@stevek> <20030430235950.GD372@phunnypharm.org> <20030430203442.A5764@morpheus> <1051894388.589.3462.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1051894388.589.3462.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 10:45:59 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, May 02, 2003 at 09:53:08AM -0700, Steve Kinneberg wrote:
> Ben,
> Here's that patch again to fix a potential crash when receiving stream
> data in packet-per-buffer mode.  I've included some changes to some of
> the debug messages in ohci1394.c to make them a little clearer and
> correctly report the sending of async stream packets.

Applied. We really need defines for some of the constants in ohci1394.c.

Thanks

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/




From: Robert Brockway <robert@timetraveller.org>
Subject: Re: Linux as a SBP-2 device
In-Reply-To: <m19Ulzk-000TqqC@cloud.wampner.org>
Message-ID: <Pine.LNX.4.53.0306240947200.9873@blake.timetraveller.org>
References: <m19Ulzk-000TqqC@cloud.wampner.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 24 06:51:11 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: eww@wampner.org
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 24 Jun 2003 eww@wampner.org wrote:

> Hi, I joined this list after seeing a message from a person named Manish
> saying that he was about to post some code to do SPB-2 device emulation
> using Linux (i.e. make Linux look like a FW HD to another computer).

Given than sbp2 devices themselves emulate a SCSI disk, this would seem to
be a lot of emulation going on :)  Surely it would make more sense to use
or improve Linux's Network Block Device code than to tie anything to sbp2
specifically.

Rob

-- 
Robert Brockway B.Sc. email: robert@timetraveller.org  ICQ: 104781119
Linux counter project ID #16440 (http://counter.li.org)
"The earth is but one country and mankind its citizens" -Baha'u'llah




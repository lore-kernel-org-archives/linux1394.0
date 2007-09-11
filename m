Date: Tue, 11 Sep 2007 21:00:43 +0200
From: Pavel Machek <pavel@ucw.cz>
Subject: regression: fireware causes oops during system
Message-ID: <20070911190043.GA1577@elf.ucw.cz>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kernel list <linux-kernel@vger.kernel.org>, ben.collins@ubuntu.com, stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

Hi!

I noticed empty suspend stopped working around 2.6.23-rc4, and it is
still present in 2.6.23-rc6. To reproduce

swapoff -a 
echo disk > /sys/power/state
echo disk > /sys/power/state

Unsetting

CONFIG_IEEE1394=y

solves the problem.
									Pavel
-- 
(english) http://www.livejournal.com/~pavelmachek
(cesky, pictures) http://atrey.karlin.mff.cuni.cz/~pavel/picture/horses/blog.html




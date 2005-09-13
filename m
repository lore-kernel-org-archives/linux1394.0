From: Pavel Machek <pavel@ucw.cz>
Subject: Re: ACPI S3 and ieee1394 don't get along
Message-ID: <20050913102049.GA1876@elf.ucw.cz>
References: <200509131156.31914.lkml@kcore.org>
Mime-Version: 1.0
In-Reply-To: <200509131156.31914.lkml@kcore.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 13 03:23:08 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jan De Luyck <lkml@kcore.org>
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Hi!

> Running kernel 2.6.13.1, no patches.
> 
> Yesterday, after putting my laptop into S3 and reviving it at home, the firewire interface was
> unusable, no response when plugging in my external disk, loading sbp2 manually didn't trigger anything.
> 

Last time I checked, you could still break ohci1394 be repeatedly
loading it and unloading it. Fix that first...
							Pavel

-- 
if you have sharp zaurus hardware you don't need... you know my address




From: Ben Collins <bcollins@debian.org>
Subject: Re: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
Message-ID: <20041220143901.GD457@phunnypharm.org>
References: <20041220015320.GO21288@stusta.de> <41C694E0.8010609@informatik.uni-bremen.de>
Mime-Version: 1.0
In-Reply-To: <41C694E0.8010609@informatik.uni-bremen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 20 07:56:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: Adrian Bunk <bunk@stusta.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

How about adding those exports into an config option ifdef that says
"Export extra IEEE-1394 symbols" and in the help explains that the symbols
may be needed for some third party modules. Give video-2-1394 as an
example.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/




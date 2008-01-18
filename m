Date: Fri, 18 Jan 2008 08:54:52 +0200
From: Mikko Rapeli <mikko.rapeli@teleca.com>
Subject: Re: [PATCH] Old libc's don't support inotify.
Message-ID: <20080118065452.GG9371@fitfioullt278>
References: <20080117141850.GE9371@fitfioullt278>
MIME-Version: 1.0
In-Reply-To: <20080117141850.GE9371@fitfioullt278>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Sorry, not subscribed. Please cc me in.

> My opinion:  Simply don't use libraw1394's juju backend on top of a too
> old libc.  Duplicating the inotify syscall interface into libraw1394 is
> just wrong.  That's not what libraw1394 is for.

In Debian case it's just the libc that's old and there is an inotify-tools
package which provides <inotifytools/inotify.h> too. I thought it would
be more portable to just embed inotify-nosys.h like is done in
avahi-daemon.

But the patches are just for those who'd like to test the juju stuff on 
older and stable setups.

-Mikko




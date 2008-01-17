Message-ID: <478F8766.4050907@s5r6.in-berlin.de>
Date: Thu, 17 Jan 2008 17:50:46 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Old libc's don't support inotify.
References: <20080117141850.GE9371@fitfioullt278>
In-Reply-To: <20080117141850.GE9371@fitfioullt278>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Mikko Rapeli wrote:
> Old libc's like the on Debian etch don't support inotify. This header file 
> copied from inotify-tools 3.3 provides the same interface.

My opinion:  Simply don't use libraw1394's juju backend on top of a too
old libc.  Duplicating the inotify syscall interface into libraw1394 is
just wrong.  That's not what libraw1394 is for.
-- 
Stefan Richter
-=====-==--- ---= =---=
http://arcgraph.de/sr/




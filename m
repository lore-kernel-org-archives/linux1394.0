Subject: Re: 1394 Driver Questions
References: <1035048862.3db1979ee70cc@imap.ru.ac.za>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <1035048862.3db1979ee70cc@imap.ru.ac.za>
Message-ID: <m37kgei9ce.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 19 11:16:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: g98t4414@campus.ru.ac.za
Cc: linux1394-devel@lists.sourceforge.net

g98t4414@campus.ru.ac.za writes:

[...]

> Is the block assignment done so that each driver can manage 15 sub modules
> e.g so that raw1394 can manage 15 of its own sub modules ?

Yes, that was the intention, but you're right, none of the drivers use
more than one minor number.  On the other hand, I don't think we'll
change this unless there's a good reason - it was a bit tricky to get
the dispatching code right (module count issues, iirc).

Kristian





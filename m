Subject: selfid in bus reset behavior in ohci1394
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1038277151.19637.192.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 25 18:28:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

I have noticed for some time that taking a certain device offline or
placing a different device online always results in zero nodecount
reported by raw1394. And, dmesg reports when this occurs:
	SelfID received, but NodeID invalid

So, I did some debugging:
In ohci1394.c:irq_handler()'s selfIDComplete event handler (line 1956) I
moved the "selfid_not_valid" label from near the bottom up to just after
the call to handle_selfid().

This seems to fix the problem for me with no apparant side effects, but
I admit I don't know enough about the process and this code to fully
understand the consequences. Can someone indicate if this a wrong move?







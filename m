From: Mathieu Chouquet-Stringer <mathieu@newview.com>
Subject: sbp2 hanging
Message-ID: <20021211181746.GA1119@shookay.newview.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 11 10:18:06 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

	Hi all,

as Ben told me, I just retrieved the latest version of the trunk using
wget. Recompiled it (under 2.4.20) and installed it. Well, it doesn't work
that well: instead of getting oops, null pointers or invalid instructions
(that's what I get with my ipod with vanilla 2.4.20), sbp2 hangs (lsmod
reports (initializing) forever and if I unplug/replug the think the machine
freezes.

I wanted to switch to the bleeding edge to see if the cure for the errors
I've seen in 2.4.20 was found.
>From the oops I've seen, under plain 2.4.20, the node manager seems to be
the culprit. I didn't have time to dig more into the code but I'll do
asap.

If you want me to provide debug data (I've decoded all the oops I got),
please let me know.

-- 
Mathieu Chouquet-Stringer              E-Mail : mathieu@newview.com
    It is exactly because a man cannot do a thing that he is a
                      proper judge of it.
                      -- Oscar Wilde




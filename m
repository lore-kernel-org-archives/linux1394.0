Subject: libiec61883 amdtp changes
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1107618199.13371.81.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  5 07:49:51 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>, Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Freebob-devel <Freebob-devel@lists.sourceforge.net>

Please review the amdtp changes I made in subversion. I made a number of
changes to address Pieter's concerns. The label is not stripped in the
receive handler - at all. The user callback can just ignore it if need
be. Hugo wants iec619883 amdtp to be able to handle ordinary PCM for the
end user, but we can add helper/parser functions as this matures and we
learn more about various devices and formats.

The transmit now adds the label for AM824 RAW only, and it applies the
correct one for sample format; xmit_init now takes a sample_format
parameter.

I added DBC to the user callback parameter list per Pieter's request.
However, now I am comparing Pieter's explanation against the
implementation and part 1 of the IEC 61883 specification, and I think
you do not want DBC, rather DBS. DBC is a continuity counter. DBS is the
data blocking size in quadlets, and in iec61883_amdtp_xmit_init() we
place the dimension into DBS. Likewise, in the receive handler, we put
the DBS into amdtp->dimension. Can you confirm this is really what you
needed, Pieter? If that is the case, then you can get this using
iec61883_amdtp_get_dimension() within the user callback, and I can drop
the dbc parameter.

There is no handling yet for compound blocks, but at least the label now
is not removed. 

The only problem I see remaining is transparancy of endianness
especially concerning the label. The user must know the amdtp handlers
are converting to and from host order. Therefore, the user callback code
must convert the quadlet back to network order to uniformly access the
label when necessary, right?






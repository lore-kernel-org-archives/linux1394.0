From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: New ISO xmit/recv API
Message-ID: <002801c290af$6dd6deb0$b50aa8c0@mknecht>
MIME-Version: 1.0
In-Reply-To: <1037757168.5309.377.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 20 08:13:05 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Steve Kinneberg' <kinnebergsteve@acmsystems.com>
Cc: 'Linux1394dev' <linux1394-devel@lists.sourceforge.net>

Steve,
   Thanks. So right you are. My speaking without the spec in hand doesn't
work.

Cheers,
Mark

<SNIP>
The spec. defines channel 31 as a kind of global broadcast channel when
sending GASP format data.  However, I believe that there is nothing in
the spec. that forbids a protocol from allocating a channel from the IRM
and using it to send async. stream data.  To allocate channel other than
channel 31 for async. stream is to get it from the IRM and _not_
allocate any bandwidth from the IRM.
<SNIP>





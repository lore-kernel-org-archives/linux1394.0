Message-ID: <05B4910E0216D411B14F00508B6A67A904537039@renexch5.rennes.thmulti.com>
From: Henry Jean-Baptiste <jean-baptiste.henry@thomson.net>
Subject: RE: amdtp streaming problem
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 20 00:56:01 2004
Content-Type: text/plain;
	charset="ISO-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Hugo Villeneuve' <hvilleneuve@cvds.com>, linux1394-devel@lists.sourceforge.net

Hello Hugo,

I am not sure that I will answer your question completely, because what I
had done with amdtp was a bit quick-and-dirty, and the issues I went into
were solved by a low-level guy, and that's not my case so I will try to
explain as much as possible.
Anyway, I have a small audio sender using amdtp module. This sender receives
packets from an IP socket and just transmits them on 1394. When no packets
arrive, the amdtp is closed, when some packets arrive the amdtp is opened
and used (the famous "write" call). When no more packets arrive, the amdtp
is closed.

What we did is to protect the "write" and "close" functions by alarms. Here
is a sample of code :

In the sending audio function :

  /* TimeOut Alarm set because write is blocking */
  previous = signal( SIGALRM, timeoutWrite );
  alarm( 1 );
  /* Send the data to the AMDTP driver */
  ret = write( amdtpFileDesc, pcmData, length );
  alarm( 0 );
  signal( SIGALRM, previous );


In the close amdtp function :

  /* TimeOut Alarm set because close is blocking !!! */
  previous = signal( SIGALRM, timeoutClose );
  alarm( 1 );
  /* Close the 1394 AMDTP device */
  close( amdtpFileDesc );
  alarm( 0 );
  signal( SIGALRM, previous );

Basically I have only the audio sending process running on my machine that's
why we used the "signal" facility.
What happens here is that when the write is stuck, the close call will also
be stuck, and that surprised me because it is supopsed to be a very simple
call that always succeeds (well I was thinking that before :).
The timeoutWrite and timeoutClose functions are just for me to make a log on
screen and adjust some parameters. This solution allows me to recover from
the blocking, so my application can reopen and use the amdtp immediately
after, automatically.

Finally, my guess is that the write blocking was caused by unsufficient
packet feeding from my IP socket. That's why I am not sure that my issue is
related to yours.

That was my 2 cents !
I hope I was not to unclear.

Cordially

Jean-Baptiste




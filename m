From: Daniel Wagner <wagi@monom.org>
Subject: Re: [Freebob-devel] libavc1394 endianness bug
References: <4288B198.7050308@esat.kuleuven.ac.be> <200505161715.23194.wagi@monom.org> <4288C5D9.5070309@joow.be>
In-Reply-To: <4288C5D9.5070309@joow.be>
MIME-Version: 1.0
Message-Id: <200505161833.48281.wagi@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 09:35:00 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: freebob-devel@lists.sourceforge.net
Cc: Pieter Palmers <pieterp@joow.be>, linux1394-devel@lists.sourceforge.net, Pieter Palmers <ppalmers@esat.kuleuven.ac.be>, Dan Dennedy <dan@dennedy.org>

> I did this to support the scenario where the length isn't an integer nb
> of quadlet_t's.
> I don't know if this is allowed by the spec, but this was just to be safe

Hmm, I didn't look into the problem but I had to patch it in order to get my 
new stream_format toy program working.  So my report is maybe wrong.

daniel




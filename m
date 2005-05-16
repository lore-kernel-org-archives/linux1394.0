From: Daniel Wagner <wagi@monom.org>
Subject: Re: [Freebob-devel] libavc1394 endianness bug
References: <4288B198.7050308@esat.kuleuven.ac.be>
In-Reply-To: <4288B198.7050308@esat.kuleuven.ac.be>
MIME-Version: 1.0
Message-Id: <200505161712.38150.wagi@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 08:13:45 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: freebob-devel@lists.sourceforge.net
Cc: Pieter Palmers <ppalmers@esat.kuleuven.ac.be>, Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Monday 16 May 2005 16:43, Pieter Palmers wrote:
> Dan,
>
> I've discovered what I believe to be a bug in libavc1394,
> avc1394_transaction_block. When doing the endianness conversion, the
> library assumes that the response is as long as the command, which isn't
> always true, especially when dealing with descriptors. See attached
> patch for details.

ATM, I am also strangling with some odd endias problems with the stream_format 
test commando. I have tried your patch. As it seems you patch has a off by 
one problem:
  ntohl_block(response, g_fcp_response_length + 1);
instead of 
  ntohl_block(response, g_fcp_response_length);

Is that possible?

daniel




Subject: Re: 1394 AV/C Tuner 1394 channel
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <4733EC63A1B1D74A9E5034CC5D2A51F660B566@korreo.ikerlan.es>
References: <4733EC63A1B1D74A9E5034CC5D2A51F660B566@korreo.ikerlan.es>
Message-Id: <1098233553.2688.4.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 19 18:00:43 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bilbao Josu <JBilbao@ikerlan.es>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2004-10-19 at 10:55 +0200, Bilbao Josu wrote:
> Does anyone know which is the 1394 channel (from 0-63) used by the tuner
> to send the data to the PC?
> 
> For example the 63 is used by the camcorder...but wich is the one used
> by the tuner?

IEC 61883-1 defines a set of register addresses you can read on a node
to get information about its virtual "plugs." channel 63 is the default
broadcast channel, which is what many devices default to. My HDTV
receiver - not AV/C Tuner - requires that I increment the peer-to-peer
connection count and set a channel in its output plug register to start
transmission. Again, libavc1394 from CVS contains some public functions
and utilities to get plug information from nodes. This unreleased code
was moved to libiec61883 in linux1394.org subversion, but the plug
functions are not exposed through headers; rather, they are wrapped
within the Connection Management Procedures defined in IEC 61883-1.






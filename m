Message-ID: <533df3cf05080813481b79e270@mail.gmail.com>
From: Michal Porzuczek <mporzuczek@gmail.com>
Subject: writing & receiving messages.
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  9 12:35:49 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I'm new to using raw1394 and I have a couple of questions about the
raw1394_write, raw1394_send & raw1394_async_send. First of all I'd
like to mention what I'm trying to do. I am trying to communicate with
a camera that has specialized Control Commands.

The way it works is I send a message to the camera and get a response
with the necessary information. When I read the description for the
_write & _send functions it says that it sends data and then waits for
a response. Is there a way to get the response? Furthermore, the
parameters include a nodeaddr_t and nodeid_t, I am wondering if the
nodeid_t is just the id_node from the handler, and I was wondering
also where I get hte nodeaddr_t from.

Thank you for your help.

Michal




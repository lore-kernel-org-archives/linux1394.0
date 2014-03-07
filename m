Message-ID: <5319B6A2.6060701@hurleysoftware.com>
Date: Fri, 07 Mar 2014 07:08:02 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH 1/5] firewire: core: Document for_each_fw_node() and
	update_tree()
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>	<1393278115-4269-2-git-send-email-peter@hurleysoftware.com>	<20140225011605.331cdeb5@stein>
	<530BF284.5050906@hurleysoftware.com>
In-Reply-To: <530BF284.5050906@hurleysoftware.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 02/24/2014 08:31 PM, Peter Hurley wrote:
> Hi Stefan,
>
> On 02/24/2014 07:16 PM, Stefan Richter wrote:
>> On Feb 24 Peter Hurley wrote:
>>> The algorithm used by for_each_fw_node() and update_tree() to
>>> visit the nodes of the topology tree has subtle and undocumented
>>> requirements and side-effects; document them.
>>>
>>> Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
>>> ---
>>>    drivers/firewire/core-topology.c | 49 +++++++++++++++++++++++++++++++++++++---
>>>    1 file changed, 46 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-topology.c
>>> index 34a17a1..7571d36 100644
>>> --- a/drivers/firewire/core-topology.c
>>> +++ b/drivers/firewire/core-topology.c
>>> @@ -318,6 +318,35 @@ static struct fw_node *build_tree(struct fw_card *card,
>>>    	return local_node;
>>>    }
>>>
>>> +/**
>>> + * for_each_fw_node() - visit each fw_node in the topology
>>> + * @card		fw_card for given topology
>>> + * @root		node to begin visit at
>>> + * @callback		function to invoke for each node
>>> + *
>>> + * Invokes @callback for each node in the topology, starting with
>>> + * the given node @root.  @root need not be the root node; commonly
>>> + * the start node is the local node.
>>> + *
>>> + * @callback is called with @card, the current visited @node, and
>>> + * the node to which @node is connected, @parent (confusingly named
>>> + * since @parent is only the 'parent' node when local_node == root_node).
>>
>> for_each_fw_node()' @root and @callback()'s @parent are obviously not "root
>> node" and "parent node" respectively in the sense of IEEE 1394 Physical
>> Layer.  Can we come up with names for these arguments which are not
>> homonymous with those IEEE 1394 terms?
>
> Sure. Is a follow-on patch ok with you or do you want me insert an
> earlier patch and rebase?
>
> @root   -> @begin ?
> @parent -> @linked ?


Thoughts?


>>> + *
>>> + * Before calling, the caller must increment card->color while
>>> + * holding card->lock and must continue to hold card->lock until
>>> + * complete with that topology.
>>
>> This can be misleading.  It sounds as if card->color is supposed to be
>> updated right before each and every call of for_each_fw_node(), which is
>> not the case for for_each_fw_node()'s use in update_tree().

Did you see this reply?

> Perhaps a special note here about update_tree()'s tightly-bound use of
> for_each_fw_node()?  Like,
>
> + * Before calling, the caller must increment card->color while
> + * holding card->lock and must continue to hold card->lock until
> + * complete with that topology.
> + *
> + * Since update_tree() edits the topology in-place, each updated node
> + * is set to the incremented card->color, which serves to limit the traversal
> + * to the @root sub-tree.
>
> ?

I could write something more generic regarding update_tree() here; like

+ * Before calling, the caller must increment card->color while
+ * holding card->lock and must continue to hold card->lock until
+ * complete with that topology.
+ *
+ * update_tree() combines direct manipulation of the topology tree with
+ * knowledge of the internal algorithm of for_each_fw_node() to limit the
+ * traversal to the @root sub-tree
+ *


>> Furthermore, I am wondering whether this is the right place to explain
>> struct fw_card.lock, struct fw_card.color, the other fw_card members
>> and their interdependencies, or whether this is better documented at
>> struct fw_card's definition.  (Not as an API to linux/firewire.h users
>> though, but core-internal; in case of some of them even internal to
>> core-topology.c.)
>
> If .color and .link were abstractions, that would be my approach, but
> both fields are artifacts of the actual algorithm used to traverse
> the topology, which is why I preferred to include it with the algorithm.
>
> The necessary locking is my standard documentation for functions;
> ie., what locks the caller needs to hold (and sometimes why).
>
>>> + *
>>> + * The topology is visited breadth-first; each node connected to
>>> + * @root is visited, then each node connected to those nodes are
>>> + * visited, and so on. The incremented color is an intrusive
>>> + * marker to indicate which nodes have been visited (to avoid
>>> + * infinite cycles).
>>> + *
>>> + * The list of nodes to visit is built intrusively using each
>>> + * node's 'link' field; thus multiple concurrent topology visits
>>> + * are not possible (which is enforced by holding the card->lock).
>>> + */
>>> +
>>>    typedef void (*fw_node_callback_t)(struct fw_card * card,
>>>    				   struct fw_node * node,
>>>    				   struct fw_node * parent);
>>> @@ -414,10 +443,24 @@ static void move_tree(struct fw_node *node0, struct fw_node *node1, int port)
>>>    	}
>>>    }
>>>
>>> -/*
>>> - * Compare the old topology tree for card with the new one specified by root.
>>> +/**
>>> + * update_tree() - compare the old and new topology
>>> + * @card		fw_card for given topology
>>> + * @root		local node for @card
>>
>> How about renaming @root to @local_node then?
>
> Yep. Will do with renaming the other parameters.
>
>>> + *
>>> + * Compare the old topology tree for @card, starting at the local
>>> + * node, with the new topology beginning at the new local node, @root.
>>>     * Queue the nodes and mark them as either found, lost or updated.
>>> - * Update the nodes in the card topology tree as we go.
>>> + * The nodes in the old topology tree are updated in-place, while
>>> + * nodes in the new topology are discarded.
>>> + *
>>> + * The new topology must be the immediate successor of the old
>>> + * topology; otherwise swapping a connected node may be overlooked.
>>> + *
>>> + * As with for_each_fw_node(), the caller must increment card->color
>>> + * while holding card->lock and continue to hold card->lock until
>>> + * update_tree() returns. And like for_each_fw_node(), the list of
>>> + * nodes to visit is built intrusively using each node's 'link' field.
>>>     */
>>>    static void update_tree(struct fw_card *card, struct fw_node *root)
>>>    {
>>
>> Ditto, wouldn't relationships between the struct fw_card members be better
>> documented at the data structure definition, rather then at some of the
>> functions that access those parts of the data structure?
>
> Same reasoning, but your call.
>
> Regards,
> Peter Hurley






defmodule Temporal.Api.Session.V1.WorkerSessionOptions do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.session.v1.WorkerSessionOptions",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  oneof :admission, 0

  field :single_session, 1,
    type: Temporal.Api.Session.V1.SingleSessionOptions,
    json_name: "singleSession",
    oneof: 0

  field :multi_session, 2,
    type: Temporal.Api.Session.V1.MultiSessionOptions,
    json_name: "multiSession",
    oneof: 0
end

defmodule Temporal.Api.Session.V1.SingleSessionOptions do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.session.v1.SingleSessionOptions",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :stable_identity, 1, type: :string, json_name: "stableIdentity"
end

defmodule Temporal.Api.Session.V1.MultiSessionOptions do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.session.v1.MultiSessionOptions",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3
end

defmodule Temporal.Api.Session.V1.ActivitySessionOptions do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.session.v1.ActivitySessionOptions",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  oneof :placement, 0

  field :workflow_session, 1, type: Google.Protobuf.Empty, json_name: "workflowSession", oneof: 0
end

defmodule Temporal.Api.Session.V1.SessionInfo do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.session.v1.SessionInfo",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :exclusive_worker, 1, type: :bool, json_name: "exclusiveWorker"
  field :worker_queue, 2, type: :string, json_name: "workerQueue"
end
